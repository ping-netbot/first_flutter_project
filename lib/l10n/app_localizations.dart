import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Shop Smart'**
  String get appTitle;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signUpTitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountButton;

  /// No description provided for @accountCreatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully'**
  String get accountCreatedTitle;

  /// No description provided for @dialogOkButton.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get dialogOkButton;

  /// No description provided for @ourProductsLabel.
  ///
  /// In en, this message translates to:
  /// **'Our Products'**
  String get ourProductsLabel;

  /// No description provided for @hotOffersLabel.
  ///
  /// In en, this message translates to:
  /// **'Hot Offers'**
  String get hotOffersLabel;

  /// No description provided for @addToCartTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCartTooltip;

  /// No description provided for @itemAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'Item added to the cart'**
  String get itemAddedMessage;

  /// No description provided for @openFirstProjectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open the first project screen'**
  String get openFirstProjectTooltip;

  /// No description provided for @switchToArabicTooltip.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get switchToArabicTooltip;

  /// No description provided for @switchToEnglishTooltip.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get switchToEnglishTooltip;

  /// No description provided for @firstProjectTitle.
  ///
  /// In en, this message translates to:
  /// **'My First Project'**
  String get firstProjectTitle;

  /// No description provided for @firstProjectCaption.
  ///
  /// In en, this message translates to:
  /// **'The two images are displayed'**
  String get firstProjectCaption;

  /// No description provided for @nameRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get nameRequiredError;

  /// No description provided for @nameCapitalError.
  ///
  /// In en, this message translates to:
  /// **'The first letter must be a capital letter'**
  String get nameCapitalError;

  /// No description provided for @emailRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get emailRequiredError;

  /// No description provided for @emailInvalidError.
  ///
  /// In en, this message translates to:
  /// **'The email must contain @'**
  String get emailInvalidError;

  /// No description provided for @passwordRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get passwordRequiredError;

  /// No description provided for @passwordShortError.
  ///
  /// In en, this message translates to:
  /// **'The password must be at least 6 characters'**
  String get passwordShortError;

  /// No description provided for @confirmRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get confirmRequiredError;

  /// No description provided for @confirmMismatchError.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match'**
  String get confirmMismatchError;

  /// No description provided for @productHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Wireless headphones'**
  String get productHeadphones;

  /// No description provided for @productWatch.
  ///
  /// In en, this message translates to:
  /// **'Smart watch'**
  String get productWatch;

  /// No description provided for @productShoe.
  ///
  /// In en, this message translates to:
  /// **'Running shoes'**
  String get productShoe;

  /// No description provided for @productBag.
  ///
  /// In en, this message translates to:
  /// **'Everyday backpack'**
  String get productBag;

  /// No description provided for @productCamera.
  ///
  /// In en, this message translates to:
  /// **'Instant camera'**
  String get productCamera;

  /// No description provided for @productLamp.
  ///
  /// In en, this message translates to:
  /// **'Desk lamp'**
  String get productLamp;

  /// No description provided for @offerHeadphones.
  ///
  /// In en, this message translates to:
  /// **'20% off wireless headphones'**
  String get offerHeadphones;

  /// No description provided for @offerWatch.
  ///
  /// In en, this message translates to:
  /// **'Buy one watch, get the second half price'**
  String get offerWatch;

  /// No description provided for @offerDelivery.
  ///
  /// In en, this message translates to:
  /// **'Free delivery over EGP 500'**
  String get offerDelivery;

  /// No description provided for @offerBundle.
  ///
  /// In en, this message translates to:
  /// **'Backpack and desk lamp bundle'**
  String get offerBundle;

  /// No description provided for @offerCamera.
  ///
  /// In en, this message translates to:
  /// **'Instant camera with a film pack'**
  String get offerCamera;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
