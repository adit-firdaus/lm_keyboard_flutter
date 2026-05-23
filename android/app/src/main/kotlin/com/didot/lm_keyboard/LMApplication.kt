package com.didot.lm_keyboard

import android.app.Application
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor

class LMApplication : Application() {

    companion object {
        const val ENGINE_ID = "lm_keyboard_engine"
    }

    override fun onCreate() {
        super.onCreate()

        // Pre-warm a FlutterEngine so the keyboard opens quickly.
        val flutterEngine = FlutterEngine(this)
        flutterEngine.navigationChannel.setInitialRoute("/keyboard")
        flutterEngine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint.createDefault()
        )
        FlutterEngineCache.getInstance().put(ENGINE_ID, flutterEngine)
    }
}
