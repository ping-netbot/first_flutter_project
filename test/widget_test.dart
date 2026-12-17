import 'package:flutter_test/flutter_test.dart';

import 'package:first_flutter_project/app.dart';

void main() {
  testWidgets('the sign up form is shown on launch', (WidgetTester tester) async {
    await tester.pumpWidget(const ShoppingApp());
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
  });

  testWidgets('an empty form shows the four validator messages', (WidgetTester tester) async {
    await tester.pumpWidget(const ShoppingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter a password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
  });
}
