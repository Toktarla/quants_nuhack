import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:ai_bank/src/config/database/preferences/app_preferences_keys.dart';

/// `SecureStorageManager` - A class to manage secure storage
/// for preserving user data.
final class SecureStorageManager {
  /// Here, we create a static const `FlutterSecureStorage` object,
  /// with `encryptedSharedPreferences` enabled for Android.

  static const FlutterSecureStorage storage = FlutterSecureStorage(
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  /// Methods for settings and getting `kToken`
  static Future<String?> getToken() async {
    try {
      final tokenString = await storage.read(key: AppPreferenceKeys.tokenPair);
      if (tokenString == null || tokenString.isEmpty) {
        return null;
      }
      return tokenString;
    } on Object catch (_) {
      return null;
    }
  }

  static Future<void> setToken({required String? value}) async {
    try {
      await storage.write(key: AppPreferenceKeys.tokenPair, value: value);
    } on Object catch (_) {
      rethrow;
    }
  }

  /// Methods for setting and getting client ID
  static Future<String?> getClientId() async {
    try {
      return await storage.read(key: AppPreferenceKeys.clientId);
    } on Object catch (_) {
      return null;
    }
  }

  static Future<void> setClientId({required String? value}) async {
    try {
      await storage.write(key: AppPreferenceKeys.clientId, value: value);
    } on Object catch (_) {
      rethrow;
    }
  }
}
