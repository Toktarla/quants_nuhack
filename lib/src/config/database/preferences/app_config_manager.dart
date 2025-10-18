import 'package:shared_preferences/shared_preferences.dart';
import 'package:ai_bank/src/config/database/preferences/app_preferences_keys.dart';
import 'package:ai_bank/src/config/database/preferences/preferences_dao.dart';

/// `AppConfigManager` - A class to manage the app configurations.
/// This class is used to manage the app configurations like first run.
final class AppConfigManager extends PreferencesDao {
  AppConfigManager._(SharedPreferences sharedPreferences)
    : super(sharedPreferences: sharedPreferences);

  factory AppConfigManager.initialize(SharedPreferences sharedPreferences) {
    _instance ??= AppConfigManager._(sharedPreferences);
    return _instance!;
  }
  static AppConfigManager? _instance;

  static AppConfigManager get instance {
    if (_instance == null) {
      throw Exception(
        'AppConfigManager not initialized. Call initialize() first.',
      );
    }
    return _instance!;
  }

  PreferencesEntry<bool> get _firstRun => boolEntry(AppPreferenceKeys.firstRun);
  PreferencesEntry<String> get _userType =>
      stringEntry(AppPreferenceKeys.userType);
  PreferencesEntry<bool> get _notificationsEnabled =>
      boolEntry(AppPreferenceKeys.notificationsEnabled);

  bool get isFirstRun {
    final value = _firstRun.read();
    if (value == null) return true;

    return value;
  }

  Future<void> setFirstRun({required bool? value}) async {
    await _firstRun.setIfNullRemove(value);
  }

  /// Get the stored user type
  String? get userType => _userType.read();

  /// Set the user type (tourist or resident)
  Future<void> setUserType({required String? userType}) async {
    await _userType.setIfNullRemove(userType);
  }

  /// Clear the stored user type
  Future<void> clearUserType() async {
    await _userType.remove();
  }

  /// Get the stored notification preference
  bool get areNotificationsEnabled {
    final value = _notificationsEnabled.read();
    return value ?? true; // Default to enabled
  }

  /// Set the notification preference
  Future<void> setNotificationsEnabled(bool enabled) async {
    await _notificationsEnabled.set(enabled);
  }

  /// Clear the notification preference
  Future<void> clearNotificationsEnabled() async {
    await _notificationsEnabled.remove();
  }
}
