import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class SafetyQuizScreen extends StatefulWidget {
  const SafetyQuizScreen({super.key});

  @override
  State<SafetyQuizScreen> createState() => _SafetyQuizScreenState();
}

class _SafetyQuizScreenState extends State<SafetyQuizScreen> {
  static const List<_QuizQuestion> _questions = [
    _QuizQuestion(
      question: 'When do you need to enter your UPI PIN?',
      options: [
        'To receive money from a friend',
        'To send money or check bank balance',
        'To claim cashback rewards',
        'To accept a refund',
      ],
      correctIndex: 1,
      explanation: 'UPI PIN is ONLY for debiting money or checking balance — never to receive funds.',
    ),
    _QuizQuestion(
      question: 'A buyer on an online marketplace sends a QR code saying "scan to receive ₹5,000". What should you do?',
      options: [
        'Scan and enter your PIN quickly',
        'Share your OTP with the buyer',
        'Decline — scanning a QR sends money, not receives',
        'Forward the QR code to a friend',
      ],
      correctIndex: 2,
      explanation: 'Scanning a QR code and entering your PIN always deducts money from your account.',
    ),
    _QuizQuestion(
      question: 'Which number is India’s official 24×7 National Cybercrime Helpline?',
      options: ['1001', '1930', '1800', '1122'],
      correctIndex: 1,
      explanation: 'Call 1930 immediately during the golden hour to help freeze fraudulent transfers.',
    ),
    _QuizQuestion(
      question: 'What should you do if a caller asks you to install AnyDesk to fix a failed refund?',
      options: [
        'Install it only for 2 minutes',
        'Give them screen access but hide your PIN',
        'Refuse and hang up immediately',
        'Send them your debit card photo instead',
      ],
      correctIndex: 2,
      explanation: 'Remote-access apps let scammers view OTPs and control your banking apps.',
    ),
    _QuizQuestion(
      question: 'Before pressing "Pay" after scanning a shop QR code, what must you verify?',
      options: [
        'The phone battery percentage',
        'The bank-verified recipient name and amount',
        'The color of the QR sticker',
        'Nothing, QR codes are always safe',
      ],
      correctIndex: 1,
      explanation: 'Always confirm the registered payee name and exact amount to avoid tampered QR stickers.',
    ),
    _QuizQuestion(
      question: 'You receive an SMS: "Your KYC expires in 1 hour! Click bit.ly/kyc-fix." What is it?',
      options: [
        'An urgent official bank reminder',
        'A routine RBI notice',
        'A phishing scam attempting to steal data',
        'A cashback notification',
      ],
      correctIndex: 2,
      explanation: 'Banks never threaten instant suspension via shortened links in SMS.',
    ),
    _QuizQuestion(
      question: 'What is the standard auto-reversal window for a failed UPI debit?',
      options: ['T+1 working day', '30 days', '6 months', 'No reversal is given'],
      correctIndex: 0,
      explanation: 'Under NPCI guidelines, failed UPI debits are auto-reversed within T+1 working days.',
    ),
    _QuizQuestion(
      question: 'A stranger shows a screenshot saying they paid you ₹2,000. What confirms receipt?',
      options: [
        'Trusting the screenshot',
        'Checking your own bank/UPI app balance & history',
        'Accepting a WhatsApp forward',
        'Entering your UPI PIN to verify',
      ],
      correctIndex: 1,
      explanation: 'Screenshots can be faked easily — always confirm inside your own bank or UPI app.',
    ),
  ];

  int _index = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;
  final List<int> _answers = [];

  void _selectOption(int optionIdx) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = optionIdx;
      _answers.add(optionIdx);
      if (optionIdx == _questions[_index].correctIndex) {
        _score++;
      }
    });
  }

  void _next(AppState state) {
    if (_index < _questions.length - 1) {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    } else {
      state.updateBestQuizScore(_score);
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
      _answers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('UPI Safety Quiz')),
      body: _finished ? _buildResults(context, state) : _buildQuestion(context, state),
    );
  }

  Widget _buildQuestion(BuildContext context, AppState state) {
    final q = _questions[_index];
    final answered = _selectedOption != null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
      children: [
        Row(
          children: [
            Text(
              'Question ${_index + 1} of ${_questions.length}',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.14),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Score: $_score',
                style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.w800, fontSize: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (_index + 1) / _questions.length,
            minHeight: 7,
            color: AppColors.primaryLight,
            backgroundColor: Colors.grey.withOpacity(0.2),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              q.question,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, height: 1.35),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(q.options.length, (i) {
          final isCorrect = i == q.correctIndex;
          final isChosen = i == _selectedOption;
          Color? borderColor;
          Color? bgColor;
          IconData? trailingIcon;
          Color? iconColor;

          if (answered) {
            if (isCorrect) {
              borderColor = AppColors.accent;
              bgColor = AppColors.accent.withOpacity(0.1);
              trailingIcon = Icons.check_circle_rounded;
              iconColor = AppColors.accent;
            } else if (isChosen) {
              borderColor = AppColors.danger;
              bgColor = AppColors.danger.withOpacity(0.1);
              trailingIcon = Icons.cancel_rounded;
              iconColor = AppColors.danger;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: bgColor ?? Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: () => _selectOption(i),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: borderColor ?? Colors.grey.withOpacity(0.22),
                      width: answered && (isCorrect || isChosen) ? 1.8 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(q.options[i], style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500))),
                      if (trailingIcon != null) Icon(trailingIcon, color: iconColor, size: 22),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: (_selectedOption == q.correctIndex ? AppColors.accent : AppColors.warning).withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              q.explanation,
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, height: 1.35),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => _next(state),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(_index == _questions.length - 1 ? 'See Results' : 'Next Question'),
          ),
        ],
      ],
    );
  }

  Widget _buildResults(BuildContext context, AppState state) {
    final pct = (_score / _questions.length * 100).round();
    final badge = pct >= 80
        ? 'UPI Safety Champion'
        : pct >= 50
            ? 'Good Awareness'
            : 'Keep Practicing';
    final badgeColor = pct >= 80
        ? AppColors.accent
        : pct >= 50
            ? AppColors.warning
            : AppColors.danger;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: [AppColors.primary, badgeColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 46),
              const SizedBox(height: 10),
              Text(badge, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(
                '$_score / ${_questions.length} Correct ($pct%)',
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                'Best Score: ${state.bestQuizScore} / ${_questions.length}',
                style: const TextStyle(color: Colors.white70, fontSize: 12.5),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Retry Quiz'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    state.setTab(0);
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text('Answer Review', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        ...List.generate(_questions.length, (i) {
          final q = _questions[i];
          final userIdx = _answers[i];
          final ok = userIdx == q.correctIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
                          color: ok ? AppColors.accent : AppColors.danger,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text('${i + 1}. ${q.question}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5))),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Correct: ${q.options[q.correctIndex]}',
                      style: const TextStyle(color: AppColors.accent, fontSize: 12.5, fontWeight: FontWeight.w600),
                    ),
                    if (!ok)
                      Text(
                        'Your answer: ${q.options[userIdx]}',
                        style: const TextStyle(color: AppColors.danger, fontSize: 12),
                      ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
