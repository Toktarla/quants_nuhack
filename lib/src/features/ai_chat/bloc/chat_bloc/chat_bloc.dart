import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_bank/src/config/network/models/result.dart';
import 'package:ai_bank/src/features/ai_chat/core/domain/models/chat_payload.dart';
import 'package:ai_bank/src/features/ai_chat/core/domain/repositories/chat_repository.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc({required this.chatRepository}) : super(ChatInitial()) {
    on<ChatSendMessageEvent>(_onSend);
  }

  final IChatRepository chatRepository;

  Future<void> _onSend(
    ChatSendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());
    final result = await chatRepository.chat(
      chatId: event.chatId,
      message: event.message,
    );
    result.when(
      success: (payload) => emit(ChatLoaded(payload: payload)),
      failure: (error) => emit(ChatError(message: error.msg)),
    );
  }
}
