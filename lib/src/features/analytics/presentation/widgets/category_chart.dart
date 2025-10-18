import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class CategoryLegend extends StatelessWidget {
  const CategoryLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildLegendItem('Food & Dining', AppColors.primary, 30),
        _buildLegendItem('Transportation', AppColors.blue, 25),
        _buildLegendItem('Shopping', AppColors.green, 20),
        _buildLegendItem('Entertainment', AppColors.orange, 15),
        _buildLegendItem('Others', AppColors.red, 10),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color, double percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.f14w400.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            '$percentage%',
            style: AppTextStyles.f14w600.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
