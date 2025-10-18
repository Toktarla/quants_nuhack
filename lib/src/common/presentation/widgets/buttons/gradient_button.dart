import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';

class GradientButton extends StatelessWidget {
  const GradientButton({
    required this.onPressed,
    required this.text,
    this.gradient = const LinearGradient(
      colors: [AppColors.primary, AppColors.primaryLight],
    ),
    super.key,
  });

  final VoidCallback onPressed;
  final String text;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
      child: AnimatedContainer(
        width: double.maxFinite,
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: gradient,
        ),
        child: Center(child: Text(text)),
      ),
    );
  }
}
