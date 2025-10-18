import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class ChatInputField extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const ChatInputField({
    super.key,
    required this.controller,
    required this.onSend,
  });

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasText = widget.controller.text.trim().isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Attachment button
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: IconButton(
            onPressed: () {
              // TODO: Add attachment functionality
            },
            icon: Icon(
              Icons.attach_file,
              color: AppColors.textSecondary,
              size: 20,
            ),
            padding: EdgeInsets.zero,
          ),
        ),
        const SizedBox(width: 12),

        // Text input
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: _hasText ? AppColors.primary : AppColors.stroke,
                width: _hasText ? 2 : 1,
              ),
            ),
            child: TextField(
              controller: widget.controller,
              maxLines: null,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                hintText: 'Type your message...',
                hintStyle: AppTextStyles.f16w400.copyWith(
                  color: AppColors.textDisabled,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              style: AppTextStyles.f16w400.copyWith(
                color: AppColors.textPrimary,
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Send button
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _hasText ? AppColors.primary : AppColors.stroke,
            borderRadius: BorderRadius.circular(20),
            boxShadow: _hasText
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: IconButton(
            onPressed: _hasText ? _sendMessage : null,
            icon: Icon(
              Icons.send,
              color: _hasText ? AppColors.white : AppColors.textDisabled,
              size: 20,
            ),
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  void _sendMessage() {
    if (_hasText) {
      widget.onSend();
    }
  }
}
