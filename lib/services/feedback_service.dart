import 'package:flutter/services.dart';

class FeedbackService {
  static const MethodChannel _channel =
      MethodChannel('com.didot.lmkeyboard/feedback');

  static Future<void> playFeedback() async {
    await _channel.invokeMethod('playFeedback');
  }
}
