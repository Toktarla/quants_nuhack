import 'package:ai_bank/src/config/network/models/request_operation.dart';
import 'package:ai_bank/src/features/ai_chat/core/domain/models/chat_payload.dart';

abstract interface class IChatRepository {
  RequestOperation<ChatPayload> chat({required String message, int? chatId});
}
