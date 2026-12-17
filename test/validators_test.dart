import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:first_flutter_project/l10n/app_localizations.dart';
import 'package:first_flutter_project/utils/validators.dart';

void main() {
  late AppLocalizations localizations;

  setUpAll(() async {
    localizations = await AppLocalizations.delegate.load(const Locale('en'));
  });

  test('the name must start with a capital letter', () {
    expect(Validators.fullName('amr', localizations), localizations.nameCapitalError);
    expect(Validators.fullName('Amr', localizations), isNull);
    expect(Validators.fullName('', localizations), localizations.nameRequiredError);
  });

  test('the email must contain an @', () {
    expect(Validators.email('amr.example.com', localizations), localizations.emailInvalidError);
    expect(Validators.email('amr@example.com', localizations), isNull);
  });

  test('the password must be at least six characters', () {
    expect(Validators.password('12345', localizations), localizations.passwordShortError);
    expect(Validators.password('123456', localizations), isNull);
  });

  test('the confirmation must match the password', () {
    expect(
      Validators.confirmPassword('123456', '654321', localizations),
      localizations.confirmMismatchError,
    );
    expect(Validators.confirmPassword('123456', '123456', localizations), isNull);
  });
}
