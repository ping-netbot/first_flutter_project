import 'package:material_ui/material_ui.dart';

/// Holds the current locale so the whole app can switch between English and Arabic
/// without threading a callback through every screen.
class LocaleController {
  const LocaleController._();

  static const Locale english = Locale('en');
  static const Locale arabic = Locale('ar');

  static final ValueNotifier<Locale> locale = ValueNotifier<Locale>(english);

  /// Flips between the two supported languages.
  static void toggle() {
    locale.value = locale.value.languageCode == 'en' ? arabic : english;
  }
}
