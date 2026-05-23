import 'package:flutter/material.dart';
import '../services/voice_service.dart';
import '../services/text_input_service.dart';
import '../services/feedback_service.dart';
import '../services/openrouter_service.dart';

class KeyboardScreen extends StatefulWidget {
  const KeyboardScreen({super.key});

  @override
  State<KeyboardScreen> createState() => _KeyboardScreenState();
}

class _KeyboardScreenState extends State<KeyboardScreen> {
  bool _isRecording = false;
  bool _isProcessing = false;

  void _onVoiceDown() async {
    setState(() => _isRecording = true);
    try {
      await VoiceService.startRecording();
    } catch (e) {
      setState(() => _isRecording = false);
      _showError('Recording failed: $e');
    }
  }

  void _onVoiceUp() async {
    setState(() {
      _isRecording = false;
      _isProcessing = true;
    });
    try {
      final result = await VoiceService.stopRecording();
      final base64 = result['base64'] as String?;
      final format = result['format'] as String? ?? 'm4a';
      if (base64 != null && base64.isNotEmpty) {
        final text = await OpenRouterService.transcribeAudio(base64, format);
        await TextInputService.commitText('$text ');
      }
    } catch (e) {
      _showError('Transcription failed: $e');
    } finally {
      setState(() => _isProcessing = false);
    }
  }

  void _showError(String msg) {
    // In IME context we can't show SnackBar easily, rely on native Toast
    debugPrint(msg);
  }

  void _onToolbarAction(String action) async {
    await FeedbackService.playFeedback();
    try {
      switch (action) {
        case 'copy':
          await TextInputService.copy();
          break;
        case 'paste':
          await TextInputService.paste();
          break;
        case 'selectAll':
          await TextInputService.selectAll();
          break;
        case 'cursorLeft':
          await TextInputService.cursorLeft();
          break;
        case 'cursorRight':
          await TextInputService.cursorRight();
          break;
        case 'deleteWord':
          await TextInputService.deleteWord();
          break;
      }
    } catch (e) {
      debugPrint('Toolbar action error: $e');
    }
  }

  Widget _toolbarButton(String label, String action) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: GestureDetector(
          onTap: () => _onToolbarAction(action),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF121212),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Toolbar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(
                children: [
                  _toolbarButton('Copy', 'copy'),
                  _toolbarButton('Paste', 'paste'),
                  _toolbarButton('All', 'selectAll'),
                  _toolbarButton('←', 'cursorLeft'),
                  _toolbarButton('→', 'cursorRight'),
                  _toolbarButton('Del⌫', 'deleteWord'),
                ],
              ),
            ),
            // Voice button
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 2, 8, 8),
              child: Listener(
                onPointerDown: (_) => _onVoiceDown(),
                onPointerUp: (_) => _onVoiceUp(),
                onPointerCancel: (_) => _onVoiceUp(),
                child: Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _isProcessing
                        ? const Color(0xFF2A4D7A)
                        : _isRecording
                            ? const Color(0xFFB00020)
                            : const Color(0xFF4A90E2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: _isProcessing
                      ? const SizedBox(
                          width: 32,
                          height: 32,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _isRecording ? Icons.mic : Icons.mic_none,
                              color: Colors.white,
                              size: 36,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _isRecording ? 'MEREKAM...' : 'HOLD TO SPEAK',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
