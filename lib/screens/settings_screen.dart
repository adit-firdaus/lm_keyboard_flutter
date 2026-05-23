import 'package:flutter/material.dart';
import '../services/openrouter_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _apiKeyController = TextEditingController();
  bool _isLoadingModels = false;
  List<Map<String, dynamic>> _models = [];
  String? _selectedModel;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final key = await OpenRouterService.getApiKey();
    final model = await OpenRouterService.getSelectedModel();
    setState(() {
      _apiKeyController.text = key ?? '';
      _selectedModel = model;
    });
  }

  Future<void> _saveApiKey() async {
    final key = _apiKeyController.text.trim();
    await OpenRouterService.setApiKey(key.isEmpty ? null : key);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('API key saved')),
      );
    }
  }

  Future<void> _refreshModels() async {
    setState(() {
      _isLoadingModels = true;
      _error = null;
    });
    try {
      final models = await OpenRouterService.fetchModels();
      setState(() {
        _models = models;
        _isLoadingModels = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoadingModels = false;
      });
    }
  }

  Future<void> _onModelSelected(String? modelId) async {
    if (modelId == null) return;
    await OpenRouterService.setSelectedModel(modelId);
    setState(() => _selectedModel = modelId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LM Keyboard Settings'),
        backgroundColor: const Color(0xFF121212),
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFF121212),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Setup Instructions',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '1. Go to Settings → System → Languages & input → On-screen keyboard → Manage keyboards\n'
              '2. Enable "LM Keyboard"\n'
              '3. Tap "Choose input method" and select LM Keyboard',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'OpenRouter API Key',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _apiKeyController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'sk-or-v1-...',
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF2C2C2C),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveApiKey,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A90E2),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Save API Key'),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Text(
                  'Transcription Model',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (_isLoadingModels)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white70,
                    ),
                  )
                else
                  TextButton(
                    onPressed: _refreshModels,
                    child: const Text('Refresh'),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.redAccent),
              ),
            if (_models.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2C2C2C),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    dropdownColor: const Color(0xFF2C2C2C),
                    value: _selectedModel,
                    hint: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Select a model',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                    items: _models.map((model) {
                      return DropdownMenuItem<String>(
                        value: model['id'] as String,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            model['name'] as String? ?? model['id'] as String,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: _onModelSelected,
                  ),
                ),
              )
            else if (!_isLoadingModels)
              const Text(
                'No models loaded. Tap Refresh to fetch available transcription models.',
                style: TextStyle(color: Colors.white54),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }
}
