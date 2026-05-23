import 'package:flutter/services.dart';

class OpenRouterService {
  static const MethodChannel _channel =
      MethodChannel('com.didot.lmkeyboard/openrouter');

  static Future<String> transcribeAudio(String base64, String format) async {
    final result = await _channel.invokeMethod('transcribeAudio', {
      'base64': base64,
      'format': format,
    });
    return result as String;
  }

  static Future<List<Map<String, dynamic>>> fetchModels() async {
    final result = await _channel.invokeMethod('fetchModels');
    final list = result as List<dynamic>;
    return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  static Future<String?> getApiKey() async {
    return await _channel.invokeMethod('getApiKey') as String?;
  }

  static Future<void> setApiKey(String? key) async {
    await _channel.invokeMethod('setApiKey', {'key': key});
  }

  static Future<String> getSelectedModel() async {
    return await _channel.invokeMethod('getSelectedModel') as String;
  }

  static Future<void> setSelectedModel(String model) async {
    await _channel.invokeMethod('setSelectedModel', {'model': model});
  }
}
