import 'chat_message.dart';

class ChatSession {
  final String id;
  final String title;
  final List<ChatMessage> messages;
  final DateTime createdAt;
  final DateTime lastMessageAt;
  final bool isActive;

  const ChatSession({
    required this.id,
    required this.title,
    required this.messages,
    required this.createdAt,
    required this.lastMessageAt,
    this.isActive = false,
  });

  factory ChatSession.dummy() {
    final now = DateTime.now();
    return ChatSession(
      id: '1',
      title: 'Investment Portfolio Analysis',
      messages: [
        ChatMessage.user(content: 'Can you analyze my current portfolio?'),
        ChatMessage.ai(
          content:
              'I\'d be happy to help analyze your portfolio. Could you share the details of your current investments?',
        ),
        ChatMessage.user(
          content: 'I have 60% stocks, 30% bonds, and 10% cash.',
        ),
        ChatMessage.ai(
          content:
              'Based on your allocation, here\'s my analysis:\n\n• Your 60% stock allocation is good for growth potential\n• 30% bonds provide stability and income\n• 10% cash offers liquidity\n\nConsider rebalancing quarterly to maintain your target allocation.',
        ),
      ],
      createdAt: now.subtract(const Duration(days: 2)),
      lastMessageAt: now.subtract(const Duration(hours: 1)),
    );
  }

  factory ChatSession.fromMessages({
    required String id,
    required List<ChatMessage> messages,
    String? title,
  }) {
    final firstMessage = messages.isNotEmpty ? messages.first : null;
    final lastMessage = messages.isNotEmpty ? messages.last : null;

    return ChatSession(
      id: id,
      title: title ?? firstMessage?.content.substring(0, 30) ?? 'New Chat',
      messages: messages,
      createdAt: firstMessage?.timestamp ?? DateTime.now(),
      lastMessageAt: lastMessage?.timestamp ?? DateTime.now(),
    );
  }
}
