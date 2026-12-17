import '../l10n/app_localizations.dart';

/// The four field validators used by the sign up form.
///
/// Each one returns null when the value is valid, or the localised message to show
/// under the field when it is not.
class Validators {
  const Validators._();

  /// The full name is required and must start with a capital letter.
  static String? fullName(String? value, AppLocalizations localizations) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) {
      return localizations.nameRequiredError;
    }
    final String firstCharacter = text.substring(0, 1);
    final bool isLetter = RegExp('[A-Za-z]').hasMatch(firstCharacter);
    if (!isLetter || firstCharacter != firstCharacter.toUpperCase()) {
      return localizations.nameCapitalError;
    }
    return null;
  }

  /// The email is required and must contain an @.
  static String? email(String? value, AppLocalizations localizations) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) {
      return localizations.emailRequiredError;
    }
    if (!text.contains('@')) {
      return localizations.emailInvalidError;
    }
    return null;
  }

  /// The password is required and must be at least six characters long.
  static String? password(String? value, AppLocalizations localizations) {
    final String text = value ?? '';
    if (text.isEmpty) {
      return localizations.passwordRequiredError;
    }
    if (text.length < 6) {
      return localizations.passwordShortError;
    }
    return null;
  }

  /// The confirmation is required and must match the password exactly.
  static String? confirmPassword(
    String? value,
    String password,
    AppLocalizations localizations,
  ) {
    final String text = value ?? '';
    if (text.isEmpty) {
      return localizations.confirmRequiredError;
    }
    if (text != password) {
      return localizations.confirmMismatchError;
    }
    return null;
  }
}
