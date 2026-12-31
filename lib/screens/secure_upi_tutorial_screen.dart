import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _TutorialStep {
  final String title;
  final String subtitle;
  final String detail;
  final String tip;
  final IconData icon;

  const _TutorialStep({
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.tip,
    required this.icon,
  });
}

class SecureUpiTutorialScreen extends StatefulWidget {
  const SecureUpiTutorialScreen({super.key});

  @override
  State<SecureUpiTutorialScreen> createState() => _SecureUpiTutorialScreenState();
}

class _SecureUpiTutorialScreenState extends State<SecureUpiTutorialScreen> {
  int _currentStep = 0;
  bool _completed = false;

  static const List<_TutorialStep> _steps = [
    _TutorialStep(
      title: 'Open Official App',
      subtitle: 'Skip links & SMS shortcuts',
      detail: 'Unlock your phone and launch your official UPI app directly from the home screen. Avoid tapping payment links from SMS, WhatsApp, or emails.',
      tip: 'Always use biometric or PIN app lock.',
      icon: Icons.phonelink_lock_rounded,
    ),
    _TutorialStep(
      title: 'Choose Payment Method',
      subtitle: 'QR code, UPI ID, or contact',
      detail: 'Select Scan QR, Pay UPI ID, or Pay Phone Number. If scanning a physical QR code, check that no fake sticker is pasted over it.',
      tip: 'Remember: scanning a QR only SENDS money.',
      icon: Icons.qr_code_scanner_rounded,
    ),
    _TutorialStep(
      title: 'Verify Payee Name',
      subtitle: 'Match bank-verified identity',
      detail: 'Check the exact registered name returned by the bank on the confirmation screen. If paying a shop or friend, confirm the name matches before continuing.',
      tip: 'Cancel immediately if the name looks unfamiliar.',
      icon: Icons.verified_user_rounded,
    ),
    _TutorialStep(
      title: 'Check Amount & Direction',
      subtitle: 'Avoid accidental extra zeros',
      detail: 'Carefully verify the amount (including decimals) and ensure the button says Pay for money you intend to send — never approve surprise collect requests.',
      tip: 'Add a short note like "Groceries" for easy tracking.',
      icon: Icons.currency_rupee_rounded,
    ),
    _TutorialStep(
      title: 'Enter UPI PIN Privately',
      subtitle: 'Shield your keypad',
      detail: 'Cover your screen in public places while entering your 4 or 6-digit UPI PIN. Never read your PIN aloud or share your screen during a call.',
      tip: 'You never need a PIN to receive money.',
      icon: Icons.pin_rounded,
    ),
    _TutorialStep(
      title: 'Confirm Receipt & UTR',
      subtitle: 'Keep proof of transaction',
      detail: 'Wait for the official "Payment Successful" status and check the 12-digit UTR number. If money is debited but fails, banks auto-reverse within T+1 working days.',
      tip: 'Save the UTR ID if you need to raise a dispute.',
      icon: Icons.receipt_long_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final progress = _completed ? 1.0 : (_currentStep + 1) / _steps.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Secure UPI Tutorial')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.menu_book_rounded, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    const Text(
                      '6-Step Safe Transaction',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15),
                    ),
                    const Spacer(),
                    Text(
                      _completed ? 'Done!' : 'Step ${_currentStep + 1}/${_steps.length}',
                      style: const TextStyle(color: Color(0xFF4ADE80), fontWeight: FontWeight.w700, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: Colors.white24,
                    color: const Color(0xFF4ADE80),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (_completed)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.accent,
                      child: Icon(Icons.check_rounded, color: Colors.white, size: 34),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Tutorial Completed!',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'You now know how to complete every UPI payment safely from start to finish.',
                      textAlign: TextAlign.center,
                      style: TextStyle(height: 1.4),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton(
                          onPressed: () => setState(() {
                            _currentStep = 0;
                            _completed = false;
                          }),
                          child: const Text('Restart'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton(
                          onPressed: () => Navigator.pop(context),
                          style: FilledButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                          child: const Text('Back'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          else
            Stepper(
              physics: const NeverScrollableScrollPhysics(),
              currentStep: _currentStep,
              onStepTapped: (i) => setState(() => _currentStep = i),
              onStepContinue: () {
                if (_currentStep < _steps.length - 1) {
                  setState(() => _currentStep++);
                } else {
                  setState(() => _completed = true);
                }
              },
              onStepCancel: _currentStep > 0 ? () => setState(() => _currentStep--) : null,
              controlsBuilder: (context, details) => Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    FilledButton(
                      onPressed: details.onStepContinue,
                      style: FilledButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                      child: Text(_currentStep == _steps.length - 1 ? 'Finish' : 'Next Step'),
                    ),
                    if (_currentStep > 0) ...[
                      const SizedBox(width: 10),
                      TextButton(onPressed: details.onStepCancel, child: const Text('Back')),
                    ],
                  ],
                ),
              ),
              steps: _steps.map((s) {
                return Step(
                  isActive: _steps.indexOf(s) <= _currentStep,
                  state: _steps.indexOf(s) < _currentStep ? StepState.complete : StepState.indexed,
                  title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(s.subtitle),
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(s.icon, color: AppColors.primaryLight, size: 20),
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(s.detail, style: const TextStyle(fontSize: 13.5, height: 1.4))),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Tip: ${s.tip}',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.accent),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}
