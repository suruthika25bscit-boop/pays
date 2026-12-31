import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/safety_analyzers.dart';
import 'qr_safety_checker_screen.dart';

class VerifyUpiScreen extends StatefulWidget {
  const VerifyUpiScreen({super.key});

  @override
  State<VerifyUpiScreen> createState() => _VerifyUpiScreenState();
}

class _VerifyUpiScreenState extends State<VerifyUpiScreen> {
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
      _result = SafetyAnalyzers.analyzeUpiId(_controller.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify UPI ID')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.verified_user_rounded, color: AppColors.accent, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Check any Virtual Payment Address (VPA) for format errors, unrecognized handles, or scam keywords.',
                    style: TextStyle(fontSize: 12.5, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'UPI ID / VPA',
              hintText: 'e.g. bookstore@okicici',
              prefixIcon: Icon(Icons.alternate_email_rounded),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ActionChip(label: const Text('bookstore@okicici'), onPressed: () => _check('bookstore@okicici')),
              ActionChip(label: const Text('kyc.refund99@fakebank'), onPressed: () => _check('kyc.refund99@fakebank')),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _check,
            icon: const Icon(Icons.search_rounded),
            label: const Text('Verify VPA'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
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
