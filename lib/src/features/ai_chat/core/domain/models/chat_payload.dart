// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_payload.freezed.dart';
part 'chat_payload.g.dart';

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({required String role, required String content}) =
      _ChatMessage;

  const ChatMessage._();

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);
}

@freezed
abstract class ChatPayload with _$ChatPayload {
  const factory ChatPayload({
    required List<ChatMessage> messages,
    int? chatId,
  }) = _ChatPayload;

  const ChatPayload._();

  factory ChatPayload.fromJson(Map<String, dynamic> json) =>
      _$ChatPayloadFromJson(json);
}
