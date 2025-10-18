import 'package:ai_bank/src/features/ai_chat/core/domain/repositories/chat_repository.dart';

/// Repositories container
base class Repositories {
  Repositories();

  // Auth
  // late final IAuthRepository authRepository;

  // Chat
  late final IChatRepository chatRepository;
}
