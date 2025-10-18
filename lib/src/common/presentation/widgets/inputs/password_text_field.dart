import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ai_bank/src/config/gen/assets.gen.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({
    required this.label,
    required this.hintText,
    super.key,
    this.controller,
    this.validator,
    this.currentFocus,
    this.nextFocus,
    this.inputFormatters,
  });

  final String label;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? currentFocus;
  final FocusNode? nextFocus;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.label, style: AppTextStyles.f12w400),
        TextFormField(
          focusNode: widget.currentFocus,
          controller: widget.controller,
          validator: widget.validator,
          obscureText: _obscureText,
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefix: const SizedBox(width: 16),
            suffixIcon: IconButton(
              icon: _obscureText
                  ? Assets.icons.eyeClose.svg(
                      colorFilter: const ColorFilter.mode(
                        AppColors.grey,
                        BlendMode.srcIn,
                      ),
                    )
                  : Assets.icons.eyeOpen.svg(
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
              onPressed: _toggleObscureText,
            ),
          ),
          textInputAction: widget.nextFocus != null
              ? TextInputAction.next
              : TextInputAction.done,
          onFieldSubmitted: (_) {
            if (widget.nextFocus != null) {
              FocusScope.of(context).requestFocus(widget.nextFocus);
            } else {
              FocusScope.of(context).unfocus();
            }
          },
          inputFormatters: widget.inputFormatters,
        ),
      ],
    );
  }
}
