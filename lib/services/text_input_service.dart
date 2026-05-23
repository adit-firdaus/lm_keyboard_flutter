import 'package:flutter/services.dart';

class TextInputService {
  static const MethodChannel _channel =
      MethodChannel('com.didot.lmkeyboard/text_input');

  static Future<void> commitText(String text) async {
    await _channel.invokeMethod('commitText', {'text': text});
  }

  static Future<void> deleteWord() async {
    await _channel.invokeMethod('deleteWord');
  }

  static Future<void> copy() async {
    await _channel.invokeMethod('copy');
  }

  static Future<void> paste() async {
    await _channel.invokeMethod('paste');
  }

  static Future<void> selectAll() async {
    await _channel.invokeMethod('selectAll');
  }

  static Future<void> cursorLeft() async {
    await _channel.invokeMethod('cursorLeft');
  }

  static Future<void> cursorRight() async {
    await _channel.invokeMethod('cursorRight');
  }
}
