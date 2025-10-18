import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';
import 'package:ai_bank/src/features/goals/presentation/pages/goals_page.dart';

class GoalCard extends StatelessWidget {
  final Goal goal;
  final VoidCallback onTap;

  const GoalCard({
    super.key,
    required this.goal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: goal.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      goal.icon,
                      color: goal.color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goal.title,
                          style: AppTextStyles.f16w600.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          goal.category,
                          style: AppTextStyles.f12w400.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: goal.progress >= 1.0 
                          ? AppColors.green.withOpacity(0.1)
                          : AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${(goal.progress * 100).toInt()}%',
                      style: AppTextStyles.f12w600.copyWith(
                        color: goal.progress >= 1.0 ? AppColors.green : AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Progress Bar
              LinearProgressIndicator(
                value: goal.progress.clamp(0.0, 1.0),
                backgroundColor: AppColors.stroke,
                valueColor: AlwaysStoppedAnimation<Color>(goal.color),
                minHeight: 8,
              ),
              const SizedBox(height: 12),
              
              // Amount and Date Info
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '₸ ${_formatAmount(goal.currentAmount)} / ₸ ${_formatAmount(goal.targetAmount)}',
                          style: AppTextStyles.f14w600.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '₸ ${_formatAmount(goal.remainingAmount)} remaining',
                          style: AppTextStyles.f12w400.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${goal.daysRemaining} days left',
                        style: AppTextStyles.f12w500.copyWith(
                          color: goal.daysRemaining < 30 ? AppColors.red : AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        'Due: ${_formatDate(goal.targetDate)}',
                        style: AppTextStyles.f12w400.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // AI Tip
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: AppColors.primary,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _getAITip(goal),
                        style: AppTextStyles.f12w500.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(0)}K';
    } else {
      return amount.toStringAsFixed(0);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _getAITip(Goal goal) {
    if (goal.progress >= 1.0) {
      return '🎉 Congratulations! You\'ve reached your goal!';
    } else if (goal.daysRemaining < 30) {
      return '⏰ Goal deadline approaching! Consider increasing your monthly savings.';
    } else if (goal.progress < 0.3) {
      return '💡 Start with small weekly deposits to build momentum.';
    } else if (goal.progress < 0.7) {
      return '📈 Great progress! Keep up the consistent saving habit.';
    } else {
      return '🏁 Almost there! You\'re in the final stretch.';
    }
  }
}
