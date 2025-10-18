import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:ai_bank/src/common/constants/app_constants.dart';
import 'package:ai_bank/src/config/network/models/base_response.dart';
import 'package:ai_bank/src/features/ai_chat/core/domain/models/chat_payload.dart';

part 'chat_api.g.dart';

@RestApi(baseUrl: AppConstants.baseUrl)
abstract class ChatApi {
  factory ChatApi(Dio dio, {String? baseUrl}) = _ChatApi;

  @POST('/v1/ai/chat')
  Future<BaseResponse<ChatPayload>> chat({
    @Body() required Map<String, dynamic> body,
  });
}
