import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';
import 'package:ai_bank/src/features/analytics/presentation/widgets/expense_chart.dart';
import 'package:ai_bank/src/features/analytics/presentation/widgets/income_chart.dart';
import 'package:ai_bank/src/features/analytics/presentation/widgets/category_chart.dart';
import 'package:ai_bank/src/features/analytics/presentation/widgets/analytics_card.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  String _selectedPeriod = 'Month';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        title: Text(
          'Analytics',
          style: AppTextStyles.f20w700.copyWith(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                _selectedPeriod = value;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Week', child: Text('Week')),
              const PopupMenuItem(value: 'Month', child: Text('Month')),
              const PopupMenuItem(value: 'Year', child: Text('Year')),
            ],
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _selectedPeriod,
                    style: AppTextStyles.f14w500.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.textSecondary,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Cards
            Row(
              children: [
                Expanded(
                  child: AnalyticsCard(
                    title: 'Total Income',
                    amount: '₸ 450,000',
                    change: '+12.5%',
                    isPositive: true,
                    icon: Icons.trending_up,
                    color: AppColors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AnalyticsCard(
                    title: 'Total Expenses',
                    amount: '₸ 320,000',
                    change: '-8.2%',
                    isPositive: true,
                    icon: Icons.trending_down,
                    color: AppColors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: AnalyticsCard(
                    title: 'Savings Rate',
                    amount: '28.9%',
                    change: '+5.1%',
                    isPositive: true,
                    icon: Icons.savings,
                    color: AppColors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AnalyticsCard(
                    title: 'Goals Progress',
                    amount: '3/5',
                    change: '60%',
                    isPositive: true,
                    icon: Icons.flag,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Income vs Expenses Chart
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Income vs Expenses',
                      style: AppTextStyles.f18w700.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: IncomeExpenseChart(period: _selectedPeriod),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Expense Categories Chart
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Expense Categories',
                      style: AppTextStyles.f18w700.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: CategoryChart(period: _selectedPeriod),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Monthly Trend Chart
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Monthly Trend',
                      style: AppTextStyles.f18w700.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: MonthlyTrendChart(period: _selectedPeriod),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 80), // Space for FAB
          ],
        ),
      ),
    );
  }
}
