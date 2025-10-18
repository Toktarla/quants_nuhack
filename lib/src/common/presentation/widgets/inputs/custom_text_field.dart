import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    required this.label,
    required this.hintText,
    super.key,
    this.controller,
    this.validator,
    this.currentFocus,
    this.nextFocus,
    this.inputFormatters,
    this.keyboardType,
    this.maxLength,
    this.onTap,
    this.readOnly = false,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.showLabel = true,
    this.prefixIcon,
    this.fillColor,
  });

  final String label;
  final String hintText;
  final TextEditingController? controller;

  final void Function()? onTap;
  final String? Function(String?)? validator;

  final FocusNode? currentFocus;
  final FocusNode? nextFocus;

  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final int? maxLength;

  final bool readOnly;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final bool showLabel;
  final Widget? prefixIcon;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLabel) Text(label, style: AppTextStyles.f14w400),
        TextFormField(
          onTap: onTap,
          focusNode: currentFocus,
          controller: controller,
          validator: validator,
          readOnly: readOnly,
          obscureText: obscureText,
          textCapitalization: textCapitalization,
          style: AppTextStyles.f16w400.copyWith(color: AppColors.lightGrey),
          decoration: InputDecoration(
            filled: fillColor != null,
            fillColor: fillColor,
            hintText: hintText,
            hintStyle: AppTextStyles.f16w400.copyWith(
              color: AppColors.lightGrey,
            ),
            prefixIcon: prefixIcon != null ? prefixIcon : null,
            prefixIconConstraints: prefixIcon != null
                ? const BoxConstraints(minWidth: 40, minHeight: 24)
                : null,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 16,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.stroke),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.stroke),
            ),
          ),
          textInputAction: nextFocus != null
              ? TextInputAction.next
              : TextInputAction.done,
          onFieldSubmitted: (_) {
            if (nextFocus != null) {
              FocusScope.of(context).requestFocus(nextFocus);
            } else {
              FocusScope.of(context).unfocus();
            }
          },
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
        ),
      ],
    );
  }
}
