// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => _ChatMessage(
  role: json['role'] as String,
  content: json['content'] as String,
);

Map<String, dynamic> _$ChatMessageToJson(_ChatMessage instance) =>
    <String, dynamic>{'role': instance.role, 'content': instance.content};

_ChatPayload _$ChatPayloadFromJson(Map<String, dynamic> json) => _ChatPayload(
  messages: (json['messages'] as List<dynamic>)
      .map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
      .toList(),
  chatId: (json['chat_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$ChatPayloadToJson(_ChatPayload instance) =>
    <String, dynamic>{
      'messages': instance.messages,
      'chat_id': instance.chatId,
    };
