import 'package:flutter/services.dart';

class VoiceService {
  static const MethodChannel _channel =
      MethodChannel('com.didot.lmkeyboard/voice');

  static Future<void> startRecording() async {
    await _channel.invokeMethod('startRecording');
  }

  static Future<Map<String, dynamic>> stopRecording() async {
    final result = await _channel.invokeMethod('stopRecording');
    return Map<String, dynamic>.from(result as Map);
  }
}
