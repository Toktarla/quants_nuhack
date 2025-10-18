import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:ai_bank/src/config/database/preferences/secure_storage_manager.dart';
import 'package:uuid/uuid.dart';

final class AppUtils {
  /// `getDeviceType` - This function returns the device type of the device.
  /// If the device is Android, it returns 'android'.
  /// If the device is iOS, it returns 'ios'.
  /// If the device is unknown, it returns 'unknown'.
  static String getDeviceType() {
    if (Platform.isAndroid) {
      return 'android';
    } else if (Platform.isIOS) {
      return 'ios';
    }
    return 'unknown';
  }

  /// Generates device information headers for HTTP requests
  static Future<Map<String, String>> generateDeviceHeaders({
    required DeviceInfoPlugin deviceInfo,
  }) async {
    // Store header values in variables
    const appName = 'smart_tourist';
    final platform = getDeviceType();

    String osVersion;
    String deviceModel;

    // Get platform-specific information
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      osVersion = androidInfo.version.release;
      deviceModel = '${androidInfo.brand} ${androidInfo.model}';
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      osVersion = iosInfo.systemVersion;
      deviceModel = iosInfo.modelName;
    } else {
      osVersion = 'unknown';
      deviceModel = 'unknown';
    }

    // Generate or retrieve client ID
    var clientId = await SecureStorageManager.getClientId();
    if (clientId == null) {
      clientId = const Uuid().v4();
      await SecureStorageManager.setClientId(value: clientId);
    }

    // Build headers map with stored values
    final headers = <String, String>{
      'X-App-Name': appName,
      'X-Platform': platform,
      'X-OS-Version': osVersion,
      'X-Device-Model': deviceModel,
      'X-Client-ID': clientId,
    };

    return headers;
  }

  static String normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'\s+'), '');
  }

  static bool gisUnauthorized(String message) {
    if (message.isEmpty) return false;

    final normalized = message.toLowerCase();
    return normalized.contains('not authorized') ||
        normalized.contains('not authorized.') ||
        normalized.contains('unauthenticated') ||
        normalized.contains('unauthenticated.') ||
        normalized.contains('not authenticated') ||
        normalized.contains('not authenticated.') ||
        normalized.contains('unauthorized.') ||
        normalized.contains('unauthorized') ||
        normalized.contains('you are not authorized.') ||
        normalized.contains('you are not authorized');
  }

  /// Determines if the avatar URL is a network URL or local file path
  static bool isNetworkUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    return url.startsWith('http://') || url.startsWith('https://');
  }
}
