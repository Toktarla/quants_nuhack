import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ai_bank/bootstrap.dart';
import 'package:ai_bank/src/common/utils/utils.dart';
import 'package:ai_bank/src/config/database/preferences/secure_storage_manager.dart';
import 'package:ai_bank/src/config/l10n/localization.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

/// Creates new `Dio` instance
@sealed
class DioModule {
  DioModule._();

  /// Конфигурация Dio
  static Future<Dio> configureDio({
    required String baseUrl,
    required DeviceInfoPlugin deviceInfo,
    Map<String, dynamic>? headers,
  }) async {
    // Generate device-specific headers
    final deviceHeaders = await AppUtils.generateDeviceHeaders(
      deviceInfo: deviceInfo,
    );

    // Log the generated device headers for debugging
    talker.debug('Generated device headers: $deviceHeaders');

    final dioHeaders =
        <String, dynamic>{
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          }
          ..addAll(deviceHeaders)
          ..addAll(headers ?? {});

    final dio = Dio()
      ..options.baseUrl = baseUrl
      ..options.headers = dioHeaders;

    dio.interceptors.addAll([
      _LanguageDioInterceptor(),
      _AuthDioInterceptor(dio: dio),
      TalkerDioLogger(
        talker: talker,
        settings: TalkerDioLoggerSettings(
          printResponseTime: true,
          printErrorHeaders: false,
          responseFilter: (response) {
            if (response.statusCode == 200 && response.data is List<int>) {
              return false;
            }
            return true;
          },
        ),
      ),
    ]);

    return dio;
  }
}

class _LanguageDioInterceptor extends Interceptor {
  _LanguageDioInterceptor();

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final locale = L10n.current.localeName;
    talker.info('Accept-Language Header Locale: $locale');
    options.headers['Accept-Language'] = locale;
    super.onRequest(options, handler);
  }
}

class _AuthDioInterceptor extends Interceptor {
  _AuthDioInterceptor({required this.dio});

  final Dio dio;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await SecureStorageManager.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(DioException e, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized errors globally
    if (e.response?.statusCode == 401) {
      talker.warning('Received 401 Unauthorized - handling token expiration');
    }

    if (e.response == null) {
      return handler.reject(e);
    }
    return handler.next(e);
  }
}
