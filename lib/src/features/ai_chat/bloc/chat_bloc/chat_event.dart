part of 'chat_bloc.dart';

sealed class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

final class ChatSendMessageEvent extends ChatEvent {
  const ChatSendMessageEvent({required this.message, this.chatId});

  final int? chatId;
  final String message;

  @override
  List<Object?> get props => [chatId, message];
}
