import 'package:flutter/material.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class TransactionTile extends StatelessWidget {
  final TransactionItem item;
  final VoidCallback? onTap;

  const TransactionTile({super.key, required this.item, this.onTap});

  IconData _iconForType(TransactionType type) {
    switch (type) {
      case TransactionType.sent:
        return Icons.north_east_rounded;
      case TransactionType.received:
        return Icons.south_west_rounded;
      case TransactionType.topUp:
        return Icons.add_card_rounded;
      case TransactionType.bill:
        return Icons.receipt_long_rounded;
    }
  }

  Color _colorForType(TransactionType type) {
    switch (type) {
      case TransactionType.sent:
        return AppColors.danger;
      case TransactionType.received:
        return AppColors.accent;
      case TransactionType.topUp:
        return AppColors.primaryLight;
      case TransactionType.bill:
        return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor = _colorForType(item.type);
    final isCredit = item.isCredit;
    return Material(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(_iconForType(item.type), color: badgeColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${item.subtitle} • ${formatShortDate(item.date)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${isCredit ? '+' : '-'}${formatCurrency(item.amount)}',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: isCredit ? AppColors.accent : Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
