import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';
import 'package:ai_bank/src/features/goals/presentation/widgets/goal_card.dart';
import 'package:ai_bank/src/features/goals/presentation/widgets/add_goal_dialog.dart';

class GoalsPage extends StatefulWidget {
  const GoalsPage({super.key});

  @override
  State<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage> {
  final List<Goal> _goals = [
    Goal(
      id: '1',
      title: 'MacBook Pro M3',
      targetAmount: 800000,
      currentAmount: 320000,
      targetDate: DateTime(2024, 12, 31),
      category: 'Technology',
      icon: Icons.laptop,
      color: AppColors.blue,
    ),
    Goal(
      id: '2',
      title: 'Travel to Japan',
      targetAmount: 500000,
      currentAmount: 150000,
      targetDate: DateTime(2025, 6, 15),
      category: 'Travel',
      icon: Icons.flight,
      color: AppColors.green,
    ),
    Goal(
      id: '3',
      title: 'Emergency Fund',
      targetAmount: 1000000,
      currentAmount: 750000,
      targetDate: DateTime(2024, 8, 30),
      category: 'Emergency',
      icon: Icons.security,
      color: AppColors.orange,
    ),
    Goal(
      id: '4',
      title: 'New Car',
      targetAmount: 3000000,
      currentAmount: 450000,
      targetDate: DateTime(2025, 3, 20),
      category: 'Transportation',
      icon: Icons.directions_car,
      color: AppColors.primary,
    ),
    Goal(
      id: '5',
      title: 'Home Renovation',
      targetAmount: 2000000,
      currentAmount: 800000,
      targetDate: DateTime(2025, 9, 10),
      category: 'Home',
      icon: Icons.home_work,
      color: AppColors.red,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        title: Text(
          'Financial Goals',
          style: AppTextStyles.f20w700.copyWith(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Show filter options
            },
            icon: const Icon(Icons.filter_list),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Card
            Card(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary.withOpacity(0.1),
                      AppColors.primaryLight.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.flag,
                        color: AppColors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Goals Progress',
                            style: AppTextStyles.f16w600.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${_goals.where((g) => g.progress >= 1.0).length}/${_goals.length} completed',
                            style: AppTextStyles.f14w400.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: _goals.fold(0.0, (sum, goal) => sum + goal.progress) / _goals.length,
                            backgroundColor: AppColors.stroke,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Goals List
            Text(
              'Your Goals',
              style: AppTextStyles.f18w700.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            ..._goals.map((goal) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GoalCard(
                goal: goal,
                onTap: () {
                  // TODO: Navigate to goal details
                },
              ),
            )),
            const SizedBox(height: 80), // Space for FAB
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddGoalDialog();
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Goal'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        heroTag: "goals_fab", // Add unique hero tag
      ),
    );
  }

  void _showAddGoalDialog() {
    showDialog(
      context: context,
      builder: (context) => AddGoalDialog(
        onGoalAdded: (goal) {
          setState(() {
            _goals.add(goal);
          });
        },
      ),
    );
  }
}

class Goal {
  final String id;
  final String title;
  final double targetAmount;
  final double currentAmount;
  final DateTime targetDate;
  final String category;
  final IconData icon;
  final Color color;

  Goal({
    required this.id,
    required this.title,
    required this.targetAmount,
    required this.currentAmount,
    required this.targetDate,
    required this.category,
    required this.icon,
    required this.color,
  });

  double get progress => currentAmount / targetAmount;
  double get remainingAmount => targetAmount - currentAmount;
  int get daysRemaining => targetDate.difference(DateTime.now()).inDays;
}
