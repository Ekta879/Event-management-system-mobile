import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventify_project/app.dart';

void main() {
  testWidgets('splash screen opens and Get Started opens onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GatherlyApp());

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/splash_screen.png',
      ),
      findsOneWidget,
    );
    expect(find.text('Get Started   →'), findsOneWidget);

    await tester.tap(find.text('Get Started   →'));
    await tester.pumpAndSettle();

    expect(find.text('Discover Amazing Events'), findsOneWidget);
  });

  testWidgets('login opens registration and validates empty fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GatherlyApp());

    await tester.tap(find.text('Get Started   →'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));

    await tester.ensureVisible(find.text('Register'));
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    expect(find.text('Create Your Account'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(4));

    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Please fill in all fields'), findsOneWidget);
  });
}
