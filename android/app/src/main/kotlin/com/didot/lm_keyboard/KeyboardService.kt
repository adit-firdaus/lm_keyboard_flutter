package com.didot.lm_keyboard

import android.inputmethodservice.InputMethodService
import android.media.AudioManager
import android.media.MediaRecorder
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.HapticFeedbackConstants
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.view.inputmethod.EditorInfo
import android.widget.Toast
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.concurrent.Executors

class KeyboardService : InputMethodService() {

    private var flutterView: FlutterView? = null
    private var flutterEngine: FlutterEngine? = null

    private lateinit var voiceChannel: MethodChannel
    private lateinit var textInputChannel: MethodChannel
    private lateinit var feedbackChannel: MethodChannel
    private lateinit var openRouterChannel: MethodChannel

    private lateinit var openRouterClient: OpenRouterClient
    private var mediaRecorder: MediaRecorder? = null
    private var audioFile: File? = null
    private val handler = Handler(Looper.getMainLooper())
    private val backgroundExecutor = Executors.newSingleThreadExecutor()
    private var recordingStartTime = 0L

    override fun onCreate() {
        super.onCreate()
        openRouterClient = OpenRouterClient(this)
    }

    override fun onCreateInputView(): View {
        var engine = FlutterEngineCache.getInstance()[LMApplication.ENGINE_ID]
        if (engine == null) {
            // Engine was destroyed (e.g., process killed). Recreate it.
            engine = FlutterEngine(this)
            engine.navigationChannel.setInitialRoute("/keyboard")
            engine.dartExecutor.executeDartEntrypoint(
                DartExecutor.DartEntrypoint.createDefault()
            )
            FlutterEngineCache.getInstance().put(LMApplication.ENGINE_ID, engine)
        }
        flutterEngine = engine

        val flutterView = FlutterView(this).also { view ->
            view.attachToFlutterEngine(engine)
        }
        this.flutterView = flutterView

        setupChannels(engine)

        // Wrap FlutterView in a container that guarantees a non-zero height
        return KeyboardContainer(this).apply {
            addView(flutterView, ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
            ))
        }
    }

    override fun onStartInputView(info: EditorInfo?, restarting: Boolean) {
        super.onStartInputView(info, restarting)
        // Notify Dart side that input field is focused so it can show the keyboard UI
        textInputChannel.invokeMethod("onInputStarted", null)
    }

    override fun onFinishInputView(finishingInput: Boolean) {
        super.onFinishInputView(finishingInput)
        cleanupRecording()
        flutterView?.detachFromFlutterEngine()
        flutterView = null
        flutterEngine = null
    }

    override fun onDestroy() {
        cleanupRecording()
        backgroundExecutor.shutdown()
        super.onDestroy()
    }

    private fun setupChannels(engine: FlutterEngine) {
        val messenger = engine.dartExecutor.binaryMessenger

        voiceChannel = MethodChannel(messenger, "com.didot.lmkeyboard/voice")
        voiceChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "startRecording" -> {
                    val error = startRecording()
                    if (error == null) result.success(null) else result.error("RECORD_ERROR", error, null)
                }
                "stopRecording" -> {
                    stopRecording { base64, format, error ->
                        if (error != null) {
                            result.error("RECORD_ERROR", error, null)
                        } else {
                            result.success(mapOf("base64" to base64, "format" to format))
                        }
                    }
                }
                else -> result.notImplemented()
            }
        }

        textInputChannel = MethodChannel(messenger, "com.didot.lmkeyboard/text_input")
        textInputChannel.setMethodCallHandler { call, result ->
            val ic = currentInputConnection
            if (ic == null) {
                result.error("NO_INPUT", "No active input connection", null)
                return@setMethodCallHandler
            }
            when (call.method) {
                "commitText" -> {
                    val text = call.argument<String>("text") ?: ""
                    ic.commitText(text, 1)
                    result.success(null)
                }
                "deleteWord" -> {
                    deleteLastWord()
                    result.success(null)
                }
                "copy" -> {
                    ic.performContextMenuAction(android.R.id.copy)
                    result.success(null)
                }
                "paste" -> {
                    ic.performContextMenuAction(android.R.id.paste)
                    result.success(null)
                }
                "selectAll" -> {
                    ic.performContextMenuAction(android.R.id.selectAll)
                    result.success(null)
                }
                "cursorLeft" -> {
                    sendDownUpKeyEvents(KeyEvent.KEYCODE_DPAD_LEFT)
                    result.success(null)
                }
                "cursorRight" -> {
                    sendDownUpKeyEvents(KeyEvent.KEYCODE_DPAD_RIGHT)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        feedbackChannel = MethodChannel(messenger, "com.didot.lmkeyboard/feedback")
        feedbackChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "playFeedback" -> {
                    playFeedback()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        openRouterChannel = MethodChannel(messenger, "com.didot.lmkeyboard/openrouter")
        openRouterChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "transcribeAudio" -> {
                    val base64 = call.argument<String>("base64") ?: ""
                    val format = call.argument<String>("format") ?: "m4a"
                    openRouterClient.transcribeAudio(base64, format) { text, error ->
                        handler.post {
                            if (text != null) result.success(text)
                            else result.error("TRANSCRIBE_ERROR", error, null)
                        }
                    }
                }
                "fetchModels" -> {
                    openRouterClient.fetchModels { models, error ->
                        handler.post {
                            if (models != null) {
                                val list = models.map {
                                    mapOf("id" to it.id, "name" to it.name, "description" to it.description)
                                }
                                result.success(list)
                            } else {
                                result.error("FETCH_ERROR", error, null)
                            }
                        }
                    }
                }
                "getApiKey" -> result.success(openRouterClient.apiKey)
                "setApiKey" -> {
                    openRouterClient.apiKey = call.argument<String>("key")
                    result.success(null)
                }
                "getSelectedModel" -> result.success(openRouterClient.selectedModel)
                "setSelectedModel" -> {
                    openRouterClient.selectedModel = call.argument<String>("model") ?: "openai/whisper-1"
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun startRecording(): String? {
        return try {
            val cacheDir = externalCacheDir ?: cacheDir
            audioFile = File(cacheDir, "voice_input_${SystemClock.elapsedRealtime()}.m4a")

            mediaRecorder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                MediaRecorder(this)
            } else {
                @Suppress("DEPRECATION")
                MediaRecorder()
            }.apply {
                setAudioSource(MediaRecorder.AudioSource.MIC)
                setOutputFormat(MediaRecorder.OutputFormat.MPEG_4)
                setAudioEncoder(MediaRecorder.AudioEncoder.AAC)
                setOutputFile(audioFile!!.absolutePath)
                prepare()
                start()
            }

            recordingStartTime = SystemClock.elapsedRealtime()
            playFeedback()
            null
        } catch (e: Exception) {
            e.printStackTrace()
            "Gagal merekam: ${e.message}"
        }
    }

    private fun stopRecording(callback: (String?, String?, String?) -> Unit) {
        val duration = SystemClock.elapsedRealtime() - recordingStartTime

        try {
            mediaRecorder?.apply { stop() }
        } catch (_: Exception) {}
        mediaRecorder?.release()
        mediaRecorder = null
        playFeedback()

        val file = audioFile
        if (duration < 500) {
            file?.delete()
            audioFile = null
            callback(null, null, "Recording too short")
            return
        }

        if (file != null && file.exists() && file.length() > 0) {
            backgroundExecutor.execute {
                try {
                    val bytes = file.readBytes()
                    val base64 = android.util.Base64.encodeToString(bytes, android.util.Base64.NO_WRAP)
                    file.delete()
                    audioFile = null
                    callback(base64, "m4a", null)
                } catch (e: Exception) {
                    file.delete()
                    audioFile = null
                    callback(null, null, "Error reading audio: ${e.message}")
                }
            }
        } else {
            file?.delete()
            audioFile = null
            callback(null, null, "Tidak ada audio terekam")
        }
    }

    private fun deleteLastWord() {
        val ic = currentInputConnection ?: return
        val before = ic.getTextBeforeCursor(100, 0)?.toString() ?: return
        if (before.isEmpty()) return

        var trimEnd = before.length
        while (trimEnd > 0 && before[trimEnd - 1].isWhitespace()) {
            trimEnd--
        }

        var wordStart = trimEnd - 1
        while (wordStart >= 0 && !before[wordStart].isWhitespace() && before[wordStart] !in listOf('.', ',', '!', '?', ';', ':')) {
            wordStart--
        }
        wordStart++

        if (wordStart < trimEnd) {
            ic.deleteSurroundingText(trimEnd - wordStart, 0)
        } else if (trimEnd > 0) {
            ic.deleteSurroundingText(before.length - wordStart, 0)
        }
    }

    private fun cleanupRecording() {
        try {
            mediaRecorder?.apply { stop() }
        } catch (_: Exception) {}
        mediaRecorder?.release()
        mediaRecorder = null
        audioFile?.delete()
        audioFile = null
    }

    private fun playFeedback() {
        val audioManager = getSystemService(AUDIO_SERVICE) as AudioManager
        audioManager.playSoundEffect(AudioManager.FX_KEY_CLICK, 0.6f)
        val view = flutterView
        if (view != null) {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
                view.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_PRESS)
            } else {
                view.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
            }
        }
    }
}
