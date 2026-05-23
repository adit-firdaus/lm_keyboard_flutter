package com.didot.lm_keyboard

import android.os.Handler
import android.os.Looper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private lateinit var openRouterClient: OpenRouterClient
    private val handler = Handler(Looper.getMainLooper())

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        openRouterClient = OpenRouterClient(this)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.didot.lmkeyboard/openrouter"
        ).setMethodCallHandler { call, result ->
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
}
