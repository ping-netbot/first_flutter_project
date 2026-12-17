// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Shop Smart';

  @override
  String get signUpTitle => 'Create your account';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get accountCreatedTitle => 'Account created successfully';

  @override
  String get dialogOkButton => 'OK';

  @override
  String get ourProductsLabel => 'Our Products';

  @override
  String get hotOffersLabel => 'Hot Offers';

  @override
  String get addToCartTooltip => 'Add to cart';

  @override
  String get itemAddedMessage => 'Item added to the cart';

  @override
  String get openFirstProjectTooltip => 'Open the first project screen';

  @override
  String get switchToArabicTooltip => 'العربية';

  @override
  String get switchToEnglishTooltip => 'English';

  @override
  String get firstProjectTitle => 'My First Project';

  @override
  String get firstProjectCaption => 'The two images are displayed';

  @override
  String get nameRequiredError => 'Please enter your full name';

  @override
  String get nameCapitalError => 'The first letter must be a capital letter';

  @override
  String get emailRequiredError => 'Please enter your email';

  @override
  String get emailInvalidError => 'The email must contain @';

  @override
  String get passwordRequiredError => 'Please enter a password';

  @override
  String get passwordShortError => 'The password must be at least 6 characters';

  @override
  String get confirmRequiredError => 'Please confirm your password';

  @override
  String get confirmMismatchError => 'The passwords do not match';

  @override
  String get productHeadphones => 'Wireless headphones';

  @override
  String get productWatch => 'Smart watch';

  @override
  String get productShoe => 'Running shoes';

  @override
  String get productBag => 'Everyday backpack';

  @override
  String get productCamera => 'Instant camera';

  @override
  String get productLamp => 'Desk lamp';

  @override
  String get offerHeadphones => '20% off wireless headphones';

  @override
  String get offerWatch => 'Buy one watch, get the second half price';

  @override
  String get offerDelivery => 'Free delivery over EGP 500';

  @override
  String get offerBundle => 'Backpack and desk lamp bundle';

  @override
  String get offerCamera => 'Instant camera with a film pack';
}
