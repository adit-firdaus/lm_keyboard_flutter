import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:android_intent_plus/android_intent.dart';
import '../theme/ios_theme.dart';
import '../services/openrouter_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentStep = 0;
  final _apiKeyController = TextEditingController();
  bool _isLoadingModels = false;
  List<Map<String, dynamic>> _models = [];
  String? _selectedModel;
  String? _error;
  bool _showKey = false;

  final List<OnboardingStep> _steps = [
    OnboardingStep(
      title: 'Enable Keyboard',
      description: 'Allow LM Keyboard to appear in your input methods',
      icon: Icons.keyboard,
    ),
    OnboardingStep(
      title: 'Set as Default',
      description: 'Choose LM Keyboard as your primary input method',
      icon: Icons.touch_app,
    ),
    OnboardingStep(
      title: 'API Key',
      description: 'Connect your OpenRouter account for AI transcription',
      icon: Icons.key,
    ),
    OnboardingStep(
      title: 'Choose Model',
      description: 'Select your preferred transcription AI model',
      icon: Icons.psychology,
    ),
    OnboardingStep(
      title: 'Ready!',
      description: 'Start using voice-powered typing',
      icon: Icons.check_circle,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedSettings();
  }

  Future<void> _loadSavedSettings() async {
    final key = await OpenRouterService.getApiKey();
    final model = await OpenRouterService.getSelectedModel();
    setState(() {
      _apiKeyController.text = key ?? '';
      _selectedModel = model;
    });
  }

  void _openKeyboardSettings() {
    final intent = AndroidIntent(
      action: 'android.settings.INPUT_METHOD_SETTINGS',
    );
    intent.launch();
  }

  void _openOpenRouterWebsite() {
    final intent = AndroidIntent(
      action: 'android.intent.action.VIEW',
      data: 'https://openrouter.ai/keys',
    );
    intent.launch();
  }

  void _openInputMethodPicker() {
    final intent = AndroidIntent(
      action: 'android.settings.INPUT_METHOD_SUBTYPE_SETTINGS',
    );
    intent.launch();
  }

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() => _currentStep++);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  Future<void> _saveApiKey() async {
    final key = _apiKeyController.text.trim();
    if (key.isEmpty) {
      _showToast('Please enter an API key');
      return;
    }
    await OpenRouterService.setApiKey(key);
    _showToast('API key saved!');
    _nextStep();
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
    _showToast('Model selected!');
  }

  void _showToast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    _showToast('Copied to clipboard');
  }

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: iOSStepIndicator(
        currentStep: _currentStep,
        totalSteps: _steps.length,
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildEnableKeyboardStep();
      case 1:
        return _buildSetDefaultStep();
      case 2:
        return _buildApiKeyStep();
      case 3:
        return _buildModelStep();
      case 4:
        return _buildReadyStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildEnableKeyboardStep() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: iOSTheme.iosBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Row(
            children: [
              Icon(Icons.shield, color: iOSTheme.iosBlue, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'LM Keyboard does not collect or store your typed text. Voice data is only sent to OpenRouter when you explicitly use voice input.',
                  style: TextStyle(
                    fontFamily: iOSTheme.fontFamily,
                    fontSize: 13,
                    color: iOSTheme.label,
                    letterSpacing: -0.08,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInstructionCard(
          steps: [
            InstructionItem(
              number: '1',
              text: 'Open Settings',
              subtext: 'System settings on your phone',
              icon: Icons.settings,
            ),
            InstructionItem(
              number: '2',
              text: 'Languages & input',
              subtext: 'Find keyboard settings',
              icon: Icons.language,
            ),
            InstructionItem(
              number: '3',
              text: 'On-screen keyboard',
              subtext: 'Manage installed keyboards',
              icon: Icons.keyboard,
            ),
            InstructionItem(
              number: '4',
              text: 'Enable LM Keyboard',
              subtext: 'Toggle the switch ON',
              icon: Icons.toggle_on,
              isAction: true,
              onTap: _openKeyboardSettings,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSetDefaultStep() {
    return _buildInstructionCard(
      steps: [
        InstructionItem(
          number: '1',
          text: 'Open any app',
          subtext: 'Messages, Notes, or Browser',
          icon: Icons.apps,
        ),
        InstructionItem(
          number: '2',
          text: 'Tap text field',
          subtext: 'To bring up the keyboard',
          icon: Icons.text_fields,
        ),
        InstructionItem(
          number: '3',
          text: 'Switch keyboard',
          subtext: 'Tap the keyboard icon in navbar',
          icon: Icons.swap_horiz,
        ),
        InstructionItem(
          number: '4',
          text: 'Choose LM Keyboard',
          subtext: 'Select it from the list',
          icon: Icons.check_circle,
          isAction: true,
          onTap: _openInputMethodPicker,
        ),
      ],
    );
  }

  Widget _buildApiKeyStep() {
    return Column(
      children: [
        iOSCard(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.key, color: iOSTheme.iosBlue),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'OpenRouter API Key',
                        style: TextStyle(
                          fontFamily: iOSTheme.fontFamily,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: iOSTheme.label,
                          letterSpacing: -0.41,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _openOpenRouterWebsite,
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Get Key'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _apiKeyController,
                  style: const TextStyle(
                    fontFamily: iOSTheme.fontFamily,
                    fontSize: 17,
                    color: iOSTheme.label,
                    letterSpacing: -0.41,
                  ),
                  obscureText: !_showKey,
                  decoration: InputDecoration(
                    hintText: 'sk-or-v1-...',
                    hintStyle: const TextStyle(
                      fontFamily: iOSTheme.fontFamily,
                      fontSize: 17,
                      color: iOSTheme.placeholderText,
                      letterSpacing: -0.41,
                    ),
                    filled: true,
                    fillColor: iOSTheme.tertiarySystemBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _showKey ? Icons.visibility_off : Icons.visibility,
                        color: iOSTheme.secondaryLabel,
                      ),
                      onPressed: () => setState(() => _showKey = !_showKey),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                iOSButton(
                  text: 'Save & Continue',
                  onPressed: _saveApiKey,
                  icon: Icons.save,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildModelStep() {
    return Column(
      children: [
        iOSCard(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.psychology, color: iOSTheme.iosBlue),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Transcription Model',
                        style: TextStyle(
                          fontFamily: iOSTheme.fontFamily,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: iOSTheme.label,
                          letterSpacing: -0.41,
                        ),
                      ),
                    ),
                    if (_isLoadingModels)
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: iOSTheme.secondaryLabel,
                        ),
                      )
                    else
                      IconButton(
                        onPressed: _refreshModels,
                        icon: const Icon(Icons.refresh, color: iOSTheme.secondaryLabel),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                if (_error != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: iOSTheme.iosRed.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, color: iOSTheme.iosRed),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _error!,
                            style: const TextStyle(
                              fontFamily: iOSTheme.fontFamily,
                              fontSize: 13,
                              color: iOSTheme.iosRed,
                              letterSpacing: -0.08,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (_models.isNotEmpty)
                  Container(
                    decoration: BoxDecoration(
                      color: iOSTheme.tertiarySystemBackground,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        dropdownColor: iOSTheme.tertiarySystemBackground,
                        value: _models.any((m) => m['id'] == _selectedModel) ? _selectedModel : null,
                        hint: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            'Select a model',
                            style: TextStyle(
                              fontFamily: iOSTheme.fontFamily,
                              fontSize: 17,
                              color: iOSTheme.placeholderText,
                              letterSpacing: -0.41,
                            ),
                          ),
                        ),
                        items: _models.map((model) {
                          return DropdownMenuItem<String>(
                            value: model['id'] as String,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                model['name'] as String? ?? model['id'] as String,
                                style: const TextStyle(
                                  fontFamily: iOSTheme.fontFamily,
                                  fontSize: 17,
                                  color: iOSTheme.label,
                                  letterSpacing: -0.41,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: _onModelSelected,
                      ),
                    ),
                  )
                else if (!_isLoadingModels)
                  Center(
                    child: Column(
                      children: [
                        const Icon(Icons.cloud_off, color: iOSTheme.secondaryLabel, size: 48),
                        const SizedBox(height: 8),
                        const Text(
                          'No models loaded yet',
                          style: TextStyle(
                            fontFamily: iOSTheme.fontFamily,
                            fontSize: 15,
                            color: iOSTheme.secondaryLabel,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: _refreshModels,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Fetch Models'),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_selectedModel != null)
          iOSButton(
            text: 'Continue',
            onPressed: _nextStep,
            icon: Icons.arrow_forward,
          ),
      ],
    );
  }

  Widget _buildReadyStep() {
    return Column(
      children: [
        const SizedBox(height: 40),
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: iOSTheme.iosBlue.withOpacity(0.15),
          ),
          child: const Icon(
            Icons.mic,
            color: iOSTheme.iosBlue,
            size: 60,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "You're All Set!",
          style: TextStyle(
            fontFamily: iOSTheme.fontFamilyDisplay,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: iOSTheme.label,
            letterSpacing: -0.36,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Open any app, tap a text field, and\nhold the blue button to speak',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: iOSTheme.fontFamily,
            fontSize: 15,
            color: iOSTheme.secondaryLabel,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 40),
        iOSCard(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildTipRow(Icons.touch_app, 'Tap', 'to place cursor'),
                const Divider(color: iOSTheme.separator, height: 1),
                _buildTipRow(Icons.mic, 'Hold', 'to record voice'),
                const Divider(color: iOSTheme.separator, height: 1),
                _buildTipRow(Icons.content_paste, 'Toolbar', 'for copy/paste/cursor'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),
        iOSButton(
          text: 'Open Keyboard',
          onPressed: () => Navigator.pushReplacementNamed(context, '/keyboard'),
          icon: Icons.keyboard,
        ),
      ],
    );
  }

  Widget _buildInstructionCard({required List<InstructionItem> steps}) {
    return iOSCard(
      child: Column(
        children: steps.asMap().entries.map((entry) {
          final step = entry.value;
          return Column(
            children: [
              InkWell(
                onTap: step.onTap,
                borderRadius: BorderRadius.circular(12),
                splashColor: Colors.transparent,
                highlightColor: Colors.white.withOpacity(0.05),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: step.isAction
                              ? iOSTheme.iosBlue.withOpacity(0.15)
                              : iOSTheme.tertiarySystemBackground,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: step.isAction
                              ? Icon(step.icon, color: iOSTheme.iosBlue, size: 20)
                              : Text(
                                  step.number,
                                  style: const TextStyle(
                                    fontFamily: iOSTheme.fontFamily,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: iOSTheme.label,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              step.text,
                              style: const TextStyle(
                                fontFamily: iOSTheme.fontFamily,
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: iOSTheme.label,
                                letterSpacing: -0.41,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              step.subtext,
                              style: const TextStyle(
                                fontFamily: iOSTheme.fontFamily,
                                fontSize: 13,
                                color: iOSTheme.secondaryLabel,
                                letterSpacing: -0.08,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (step.isAction)
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: iOSTheme.secondaryLabel,
                          size: 14,
                        ),
                    ],
                  ),
                ),
              ),
              if (entry.key < steps.length - 1)
                const Padding(
                  padding: EdgeInsets.only(left: 64),
                  child: Divider(
                    color: iOSTheme.separator,
                    height: 0.5,
                    thickness: 0.5,
                  ),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTipRow(IconData icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: iOSTheme.iosBlue, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontFamily: iOSTheme.fontFamily,
                  fontSize: 15,
                  color: iOSTheme.secondaryLabel,
                  letterSpacing: -0.5,
                ),
                children: [
                  TextSpan(
                    text: '$title ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: iOSTheme.label,
                    ),
                  ),
                  TextSpan(text: desc),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final step = _steps[_currentStep];

    return Scaffold(
      backgroundColor: iOSTheme.systemBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildStepIndicator(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: iOSTheme.iosBlue.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            step.icon,
                            color: iOSTheme.iosBlue,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                step.title,
                                style: const TextStyle(
                                  fontFamily: iOSTheme.fontFamilyDisplay,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: iOSTheme.label,
                                  letterSpacing: -0.32,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                step.description,
                                style: const TextStyle(
                                  fontFamily: iOSTheme.fontFamily,
                                  fontSize: 15,
                                  color: iOSTheme.secondaryLabel,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildStepContent(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            if (_currentStep < _steps.length - 1 && _currentStep != 2 && _currentStep != 3)
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    if (_currentStep > 0)
                      Expanded(
                        child: iOSButton(
                          text: 'Back',
                          onPressed: _prevStep,
                          style: iOSButtonStyle.tinted,
                        ),
                      ),
                    if (_currentStep > 0) const SizedBox(width: 12),
                    Expanded(
                      flex: _currentStep > 0 ? 1 : 2,
                      child: iOSButton(
                        text: 'Next',
                        onPressed: _nextStep,
                      ),
                    ),
                  ],
                ),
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

class OnboardingStep {
  final String title;
  final String description;
  final IconData icon;

  OnboardingStep({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class InstructionItem {
  final String number;
  final String text;
  final String subtext;
  final IconData icon;
  final bool isAction;
  final VoidCallback? onTap;

  InstructionItem({
    required this.number,
    required this.text,
    required this.subtext,
    required this.icon,
    this.isAction = false,
    this.onTap,
  });
}
