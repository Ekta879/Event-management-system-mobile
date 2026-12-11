import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventify_project/app.dart';

Future<void> _pumpPhoneApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const GatherlyApp());
}

void main() {
  testWidgets('splash and onboarding lead to login', (
    WidgetTester tester,
  ) async {
    await _pumpPhoneApp(tester);

    expect(find.text('Get Started'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Discover Amazing Events'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Login Page'), findsNothing);
  });

  testWidgets('registration validates fields then opens dashboard', (
    WidgetTester tester,
  ) async {
    await _pumpPhoneApp(tester);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Register'), findsOneWidget);
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    expect(find.text('Create Your Account'), findsOneWidget);
    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pump();
    expect(find.text('Please fill in all fields'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Alex Gatherly');
    await tester.enterText(find.byType(TextField).at(1), 'alex@example.com');
    await tester.enterText(find.byType(TextField).at(2), 'password123');
    await tester.enterText(find.byType(TextField).at(3), 'password123');
    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Find your next experience'), findsOneWidget);
    expect(find.text('Featured event'), findsOneWidget);
  });

  testWidgets('valid login opens dashboard', (WidgetTester tester) async {
    await _pumpPhoneApp(tester);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'alex@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password123');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    expect(find.text('Find your next experience'), findsOneWidget);
  });
}
