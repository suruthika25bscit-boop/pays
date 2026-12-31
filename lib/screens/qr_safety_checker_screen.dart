import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/safety_analyzers.dart';

class QrSafetyCheckerScreen extends StatefulWidget {
  const QrSafetyCheckerScreen({super.key});

  @override
  State<QrSafetyCheckerScreen> createState() => _QrSafetyCheckerScreenState();
}

class _QrSafetyCheckerScreenState extends State<QrSafetyCheckerScreen> {
  final _controller = TextEditingController();
  RiskAssessment? _result;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _inspect([String? preset]) {
    if (preset != null) {
      _controller.text = preset;
    }
    setState(() {
      _result = SafetyAnalyzers.analyzeUpiQr(_controller.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Safety Checker')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.qr_code_scanner_rounded, color: AppColors.primaryLight, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Paste a decoded UPI QR link to inspect payee details, amount, and scam keywords before paying.',
                    style: TextStyle(fontSize: 12.5, height: 1.35),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'UPI QR Payload',
              hintText: 'upi://pay?pa=shop@okhdfcbank&pn=FreshMart&am=250',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ActionChip(
                label: const Text('Try Safe Shop QR'),
                onPressed: () => _inspect('upi://pay?pa=freshmart@okhdfcbank&pn=FreshMart&am=250&tn=Groceries'),
              ),
              ActionChip(
                label: const Text('Try Scam Refund QR'),
                onPressed: () => _inspect('upi://pay?pa=kycrefund999888@unknown&am=15000&tn=Instant%20Refund'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _inspect,
            icon: const Icon(Icons.security_rounded),
            label: const Text('Analyze QR Payload'),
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

class RiskResultCard extends StatelessWidget {
  final RiskAssessment result;
  const RiskResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final color = result.level == RiskLevel.safe
        ? AppColors.accent
        : result.level == RiskLevel.caution
            ? AppColors.warning
            : AppColors.danger;
    final icon = result.level == RiskLevel.safe
        ? Icons.verified_user_rounded
        : result.level == RiskLevel.caution
            ? Icons.warning_amber_rounded
            : Icons.dangerous_rounded;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(result.headline, style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.w800)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text('Risk ${result.score}', style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800)),
                ),
              ],
            ),
            if (result.parsedFields.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 10),
              ...result.parsedFields.entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    children: [
                      Text(e.key, style: Theme.of(context).textTheme.bodySmall),
                      const Spacer(),
                      Flexible(
                        child: Text(
                          e.value,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 10),
            ...result.findings.map(
              (f) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: color, fontWeight: FontWeight.w800)),
                    Expanded(child: Text(f, style: const TextStyle(fontSize: 12.5, height: 1.35))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
