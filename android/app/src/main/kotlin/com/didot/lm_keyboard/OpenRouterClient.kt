package com.didot.lm_keyboard

import android.content.Context
import android.content.SharedPreferences
import okhttp3.*
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONObject
import java.io.IOException
import java.util.concurrent.TimeUnit

class OpenRouterClient(context: Context) {

    private val client = OkHttpClient.Builder()
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(60, TimeUnit.SECONDS)
        .build()

    private val prefs: SharedPreferences =
        context.getSharedPreferences("lm_keyboard_prefs", Context.MODE_PRIVATE)

    var apiKey: String?
        get() = prefs.getString("openrouter_api_key", null)
        set(value) = prefs.edit().putString("openrouter_api_key", value).apply()

    var selectedModel: String
        get() = prefs.getString("selected_model", "openai/whisper-1") ?: "openai/whisper-1"
        set(value) = prefs.edit().putString("selected_model", value).apply()

    fun transcribeAudio(
        audioBase64: String,
        format: String,
        callback: (String?, String?) -> Unit
    ) {
        val key = apiKey
        if (key.isNullOrBlank()) {
            callback(null, "API key belum diatur. Masukkan OpenRouter API key di app LM Keyboard.")
            return
        }

        val json = JSONObject().apply {
            put("model", selectedModel)
            put("input_audio", JSONObject().apply {
                put("data", audioBase64)
                put("format", format)
            })
        }

        val body = json.toString().toRequestBody("application/json".toMediaType())

        val request = Request.Builder()
            .url("https://openrouter.ai/api/v1/audio/transcriptions")
            .post(body)
            .header("Authorization", "Bearer $key")
            .header("Content-Type", "application/json")
            .build()

        client.newCall(request).enqueue(object : Callback {
            override fun onFailure(call: Call, e: IOException) {
                callback(null, "Network error: ${e.message}")
            }

            override fun onResponse(call: Call, response: Response) {
                val bodyString = response.body?.string()
                if (!response.isSuccessful || bodyString == null) {
                    callback(null, "API error ${response.code}: $bodyString")
                    return
                }

                try {
                    val jsonResponse = JSONObject(bodyString)
                    val text = jsonResponse.optString("text", "")
                    if (text.isNotEmpty()) {
                        callback(text, null)
                    } else {
                        callback(null, "Transkripsi kosong")
                    }
                } catch (e: Exception) {
                    callback(null, "Parse error: ${e.message}")
                }
            }
        })
    }

    fun fetchModels(callback: (List<ModelInfo>?, String?) -> Unit) {
        val key = apiKey
        if (key.isNullOrBlank()) {
            callback(null, "API key belum diatur")
            return
        }

        val request = Request.Builder()
            .url("https://openrouter.ai/api/v1/models")
            .header("Authorization", "Bearer $key")
            .build()

        client.newCall(request).enqueue(object : Callback {
            override fun onFailure(call: Call, e: IOException) {
                callback(null, "Network error: ${e.message}")
            }

            override fun onResponse(call: Call, response: Response) {
                val bodyString = response.body?.string()
                if (!response.isSuccessful || bodyString == null) {
                    callback(null, "API error ${response.code}")
                    return
                }

                try {
                    val json = JSONObject(bodyString)
                    val data = json.getJSONArray("data")
                    val models = mutableListOf<ModelInfo>()
                    for (i in 0 until data.length()) {
                        val obj = data.getJSONObject(i)
                        val id = obj.optString("id", "")
                        val name = obj.optString("name", id)
                        val description = obj.optString("description", "")

                        val isAudioModel = id.contains("whisper", ignoreCase = true)
                                || id.contains("transcribe", ignoreCase = true)
                                || id.contains("chirp", ignoreCase = true)
                                || description.contains("transcription", ignoreCase = true)
                                || description.contains("speech-to-text", ignoreCase = true)
                                || description.contains("audio", ignoreCase = true)

                        if (isAudioModel) {
                            models.add(ModelInfo(id, name, description))
                        }
                    }
                    callback(models, null)
                } catch (e: Exception) {
                    callback(null, "Parse error: ${e.message}")
                }
            }
        })
    }

    data class ModelInfo(
        val id: String,
        val name: String,
        val description: String
    ) {
        override fun toString(): String = name
    }
}
