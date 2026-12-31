import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/safety_analyzers.dart';
import 'qr_safety_checker_screen.dart';

class LinkCheckerScreen extends StatefulWidget {
  const LinkCheckerScreen({super.key});

  @override
  State<LinkCheckerScreen> createState() => _LinkCheckerScreenState();
}

class _LinkCheckerScreenState extends State<LinkCheckerScreen> {
  final _controller = TextEditingController();
  RiskAssessment? _result;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _check([String? preset]) {
    if (preset != null) {
      _controller.text = preset;
    }
    setState(() {
      _result = SafetyAnalyzers.analyzeUrl(_controller.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Phishing Link Checker')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.warning.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.link_off_rounded, color: AppColors.warning, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Paste a suspicious SMS or WhatsApp link here without opening it to detect phishing red flags.',
                    style: TextStyle(fontSize: 12.5, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Website Link (URL)',
              hintText: 'https://example.com',
              prefixIcon: Icon(Icons.link_rounded),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ActionChip(
                label: const Text('Try Safe Official URL'),
                onPressed: () => _check('https://cybercrime.gov.in'),
              ),
              ActionChip(
                label: const Text('Try Phishing Link'),
                onPressed: () => _check('http://bit.ly/bank-kyc-update.apk'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _check,
            icon: const Icon(Icons.radar_rounded),
            label: const Text('Inspect Link'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          if (_result != null) ...[
            const SizedBox(height: 20),
            RiskResultCard(result: _result!),
          ],
        ],
      ),
    );
  }
}
