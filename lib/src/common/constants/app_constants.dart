import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:ai_bank/src/common/utils/input_formatters.dart';

/// `AppConstants` is a class that holds all the
/// base `static` constants used in the app.
abstract class AppConstants {
  static const String baseUrl = 'https://smarttourist.kz/api';
  static const String appName = 'Smart Tourist';

  static MaskTextInputFormatter createPhoneFormatter({String? initialValue}) =>
      PhoneTextInputFormatter(initialText: initialValue);

  static const (double, double) defaultMapCenter = (51.148514, 71.430655);
  static const double defaultZoom = 15;

  static const String supportEmail = 'info@avtotime.kz';
  static const String whatsappNumber = '+77476791050';
  static const String whatsappNumberUrl = 'https://wa.me/+77476791050';
  static const String appStoreUrl = 'https://apps.apple.com/app/idX8464296DH';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=com.thousand.smart_tourist';
}
