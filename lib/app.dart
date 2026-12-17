import 'package:material_ui/material_ui.dart';

import 'core/app_colors.dart';
import 'core/locale_controller.dart';
import 'l10n/app_localizations.dart';
import 'screens/sign_up_screen.dart';

/// Root widget: theme, localisation delegates and the starting screen.
class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LocaleController.locale,
      builder: (BuildContext context, Locale locale, Widget? child) {
        return MaterialApp(
          onGenerateTitle: (BuildContext context) =>
              AppLocalizations.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(
            useMaterial3: true,
            fontFamily: 'Suwannaphum',
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
            scaffoldBackgroundColor: AppColors.background,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.surface,
              foregroundColor: AppColors.ink,
              elevation: 0,
              centerTitle: true,
            ),
          ),
          home: const SignUpScreen(),
        );
      },
    );
  }
}
