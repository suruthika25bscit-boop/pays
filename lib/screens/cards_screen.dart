import 'package:flutter/material.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.92);
  int _selectedIdx = 0;
  bool _showDetails = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showAddCardSheet(BuildContext context, AppState state) {
    String network = 'VISA';
    final limitController = TextEditingController(text: '50000');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(20, 4, 20, MediaQuery.of(ctx).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('New Virtual Card', style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'VISA', label: Text('VISA')),
                  ButtonSegment(value: 'MASTERCARD', label: Text('Mastercard')),
                ],
                selected: {network},
                onSelectionChanged: (s) => setModalState(() => network = s.first),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: limitController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Monthly Limit (₹)',
                  prefixIcon: Icon(Icons.speed_rounded),
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () {
                  final limit = double.tryParse(limitController.text.trim()) ?? 50000;
                  state.addVirtualCard(network, limit);
                  Navigator.pop(ctx);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Create Card'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final cards = state.cards;
    final activeIdx = _selectedIdx.clamp(0, cards.length - 1);
    final activeCard = cards[activeIdx];
    final usage = activeCard.monthlyLimit > 0
        ? (activeCard.monthlySpent / activeCard.monthlyLimit).clamp(0.0, 1.0)
        : 0.0;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              Text(
                'My Cards',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              FilledButton.tonalIcon(
                onPressed: () => _showAddCardSheet(context, state),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 205,
            child: PageView.builder(
              controller: _pageController,
              itemCount: cards.length,
              onPageChanged: (i) => setState(() => _selectedIdx = i),
              itemBuilder: (context, idx) => Padding(
                padding: const EdgeInsets.only(right: 12),
                child: _VirtualCardWidget(card: cards[idx], showDetails: _showDetails),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              cards.length,
              (i) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: i == activeIdx ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == activeIdx ? AppColors.primaryLight : Colors.grey.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('Monthly Spending Limit', style: TextStyle(fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text('${(usage * 100).toStringAsFixed(0)}%', style: const TextStyle(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: usage,
                      minHeight: 8,
                      color: activeCard.isFrozen ? Colors.grey : AppColors.accent,
                      backgroundColor: Colors.grey.withOpacity(0.2),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${formatCurrency(activeCard.monthlySpent)} spent of ${formatCurrency(activeCard.monthlyLimit)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(
                    activeCard.isFrozen ? Icons.ac_unit_rounded : Icons.lock_open_rounded,
                    color: activeCard.isFrozen ? AppColors.primaryLight : AppColors.accent,
                  ),
                  title: const Text('Freeze Card', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(activeCard.isFrozen ? 'Card is temporarily disabled' : 'Card is active for payments'),
                  value: activeCard.isFrozen,
                  onChanged: (_) => state.toggleCardFreeze(activeCard.id),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    _showDetails ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: AppColors.primaryLight,
                  ),
                  title: Text(
                    _showDetails ? 'Hide Card Details' : 'Show Card Details',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => setState(() => _showDetails = !_showDetails),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VirtualCardWidget extends StatelessWidget {
  final BankCard card;
  final bool showDetails;

  const _VirtualCardWidget({required this.card, required this.showDetails});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: card.isFrozen
              ? [const Color(0xFF475569), const Color(0xFF64748B)]
              : card.gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.contactless_rounded, color: Colors.white70),
              const Spacer(),
              Text(
                card.isFrozen ? 'FROZEN' : card.network,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1.2),
              ),
            ],
          ),
          const Spacer(),
          Text(
            showDetails ? '4532  8910  2234  ${card.last4}' : '••••  ••••  ••••  ${card.last4}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('CARD HOLDER', style: TextStyle(color: Colors.white60, fontSize: 10)),
                    Text(card.holderName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('EXPIRES', style: TextStyle(color: Colors.white60, fontSize: 10)),
                  Text(card.expiry, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
