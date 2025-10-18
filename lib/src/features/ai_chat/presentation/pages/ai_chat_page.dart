import 'package:flutter/material.dart';
import 'package:ai_bank/src/common/models/chat_message.dart';
import 'package:ai_bank/src/common/models/chat_session.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';
import 'package:ai_bank/src/features/ai_chat/presentation/widgets/chat_message_bubble.dart';
import 'package:ai_bank/src/features/ai_chat/presentation/widgets/chat_input_field.dart';

class AiChatPage extends StatefulWidget {
  const AiChatPage({super.key});

  @override
  State<AiChatPage> createState() => _AiChatPageState();
}

class _AiChatPageState extends State<AiChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addWelcomeMessage() {
    setState(() {
      _messages.add(
        ChatMessage.ai(
          content:
              'Hello! I\'m your AI financial assistant. How can I help you today?',
        ),
      );
    });
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage.user(content: text));
      _messageController.clear();
      _isTyping = true;
    });

    _scrollToBottom();

    // Simulate AI response
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isTyping = false;
        _messages.add(ChatMessage.ai(content: _generateDummyResponse(text)));
      });
      _scrollToBottom();
    });
  }

  String _generateDummyResponse(String userMessage) {
    // Simple dummy responses based on keywords
    final message = userMessage.toLowerCase();

    if (message.contains('portfolio') || message.contains('investment')) {
      return 'I can help you analyze your investment portfolio. Could you share more details about your current holdings and investment goals?';
    } else if (message.contains('budget') || message.contains('expense')) {
      return 'Let\'s work on your budget together. I can help you track expenses and create a financial plan that works for you.';
    } else if (message.contains('saving') || message.contains('save')) {
      return 'Great! Saving is an important part of financial health. What specific savings goals are you working towards?';
    } else if (message.contains('debt') || message.contains('loan')) {
      return 'I understand you\'re concerned about debt. Let me help you create a strategy to manage and reduce your debt effectively.';
    } else {
      return 'That\'s an interesting question! I\'m here to help with all your financial needs. Could you provide more details so I can give you the best advice?';
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.smart_toy,
                color: AppColors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Assistant',
                  style: AppTextStyles.f16w600.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Online',
                  style: AppTextStyles.f12w400.copyWith(color: AppColors.green),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Open chat history
            },
            icon: const Icon(Icons.history),
            tooltip: 'Chat History',
          ),
          IconButton(
            onPressed: () {
              // TODO: Clear chat
              _clearChat();
            },
            icon: const Icon(Icons.clear_all),
            tooltip: 'Clear Chat',
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return ChatMessageBubble(
                    message: ChatMessage.ai(
                      content: 'Typing...',
                      isTyping: true,
                    ),
                  );
                }
                return ChatMessageBubble(message: _messages[index]);
              },
            ),
          ),

          // Input Field
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColors.cardShadow,
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: ChatInputField(
              controller: _messageController,
              onSend: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  void _clearChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Clear Chat',
          style: AppTextStyles.f18w700.copyWith(color: AppColors.textPrimary),
        ),
        content: Text(
          'Are you sure you want to clear all messages?',
          style: AppTextStyles.f16w400.copyWith(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.f16w500.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _messages.clear();
                _addWelcomeMessage();
              });
            },
            child: Text(
              'Clear',
              style: AppTextStyles.f16w500.copyWith(color: AppColors.red),
            ),
          ),
        ],
      ),
    );
  }
}
