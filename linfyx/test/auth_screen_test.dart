import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linfyx/screens/auth_screen.dart';

void main() {
  testWidgets('AuthScreen has a login and sign up button', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: AuthScreen(),
        ),
      ),
    );

    final loginButton = find.widgetWithText(ElevatedButton, 'Login');
    final signUpButton = find.widgetWithText(TextButton, 'Sign Up');

    expect(loginButton, findsOneWidget);
    expect(signUpButton, findsOneWidget);
  });
}
