import 'package:flutter/material.dart';
import 'package:spa_project/theme/app_colors.dart';

class SubscriptionModal extends StatefulWidget {
  const SubscriptionModal({super.key});

  @override
  State<SubscriptionModal> createState() => _SubscriptionModalState();
}

class _SubscriptionModalState extends State<SubscriptionModal> {
  int? selectedMonths;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: MediaQuery.of(context).viewInsets.bottom + MediaQuery.of(context).padding.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 20), decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
          Text('Выбери срок абонемента', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 24),
          _buildMonthOption(3),
          const SizedBox(height: 12),
          _buildMonthOption(6),
          const SizedBox(height: 12),
          _buildMonthOption(12),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed:
                  selectedMonths != null
                      ? () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Выбран абонемент на $selectedMonths месяцев')));
                      }
                      : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                disabledBackgroundColor: Colors.grey[300],
                elevation: 0,
              ),
              child: Text('Подтвердить', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter', color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthOption(int months) {
    final theme = Theme.of(context);
    final isSelected = selectedMonths == months;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMonths = months;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : AppColors.bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent, width: 2),
        ),
        child: Row(
          children: [
            Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? AppColors.primary : Colors.grey),
            const SizedBox(width: 12),
            Text('$months месяцев', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter', fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}
