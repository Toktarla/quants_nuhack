import 'package:ai_bank/src/config/l10n/localization.dart';

class ValidatorUtils {
  ValidatorUtils._();

  static String? notEmptyField(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.current.requiredFieldError;
    }
    return null;
  }

  static String? phoneField(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.current.requiredFieldError;
    }
    if (value.length < 16) {
      return L10n.current.invalidFormatError;
    }
    return null;
  }

  static String? emailField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.current.requiredFieldError;
    }

    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return L10n.current.invalidFormatError;
    }

    return null;
  }

  static String? passportNumberField(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.current.requiredFieldError;
    }
    if (value.length < 8) {
      return L10n.current.invalidFormatError;
    }
    return null;
  }

  static String? confirmationCodeField(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.current.requiredFieldError;
    }
    if (value.length < 4) {
      return L10n.current.invalidFormatError;
    }
    return null;
  }

  static String? nameField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.current.requiredFieldError;
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length < 2) {
      return L10n.current.minLengthError;
    }

    final nameRegex = RegExp(r"^[\p{L}\s]+$", unicode: true);
    if (!nameRegex.hasMatch(trimmedValue)) {
      return L10n.current.onlyLettersError;
    }

    return null;
  }
}
