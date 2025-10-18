import 'package:ai_bank/src/common/utils/mixin/base_repository.dart';
import 'package:ai_bank/src/config/network/models/request_operation.dart';
import 'package:ai_bank/src/features/ai_chat/core/data/chat_api.dart';
import 'package:ai_bank/src/features/ai_chat/core/domain/models/chat_payload.dart';
import 'package:ai_bank/src/features/ai_chat/core/domain/repositories/chat_repository.dart';

final class ChatRepository with BaseRepository implements IChatRepository {
  ChatRepository({required this.client});

  final ChatApi client;

  @override
  RequestOperation<ChatPayload> chat({
    required String message,
    int? chatId,
  }) async {
    return handleOperation(
      operation: () async {
        final resp = await client.chat(
          body: {if (chatId != null) 'chat_id': chatId, 'message': message},
        );
        return resp.data;
      },
    );
  }
}
