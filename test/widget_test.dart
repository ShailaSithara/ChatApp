import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chat_app/src/app.dart';
import 'package:chat_app/src/presentation/pages/sign_in_page.dart';

void main() {
  testWidgets('CleanChat app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: CleanChatApp(),
      ),
    );

    // Wait for any async operations to complete
    await tester.pumpAndSettle();

    // Verify that we start on the Sign In page (since user is not authenticated)
    expect(find.text('CleanChat'), findsOneWidget);
    expect(find.text('Connect with your friends'), findsOneWidget);
    
    // Verify Sign In/Sign Up toggle buttons exist
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
    
    // Verify input fields exist
    expect(find.byType(TextField), findsNWidgets(2)); // Email and Password fields
  });

  testWidgets('Sign In page displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SignInPage(),
      ),
    );

    await tester.pumpAndSettle();

    // Check for key UI elements
    expect(find.text('CleanChat'), findsOneWidget);
    expect(find.text('Connect with your friends'), findsOneWidget);
    expect(find.byIcon(Icons.chat_bubble_rounded), findsOneWidget);
    
    // Check for email and password fields
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });

  testWidgets('Toggle between Sign In and Sign Up', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SignInPage(),
      ),
    );

    await tester.pumpAndSettle();

    // Initially should show "Sign In" button
    expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);

    // Tap on "Sign Up" toggle
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    // Should now show "Create Account" button
    expect(find.widgetWithText(ElevatedButton, 'Create Account'), findsOneWidget);

    // Tap on "Sign In" toggle again
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    // Should be back to "Sign In" button
    expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);
  });

  testWidgets('Email and Password fields accept input', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SignInPage(),
      ),
    );

    await tester.pumpAndSettle();

    // Find the email field and enter text
    final emailField = find.widgetWithText(TextField, 'Email');
    await tester.enterText(emailField, 'test@example.com');
    expect(find.text('test@example.com'), findsOneWidget);

    // Find the password field and enter text
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');
    expect(find.text('password123'), findsOneWidget);
  });

  testWidgets('App theme uses correct colors', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: CleanChatApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Get the MaterialApp widget
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    
    // Verify theme properties
    expect(materialApp.theme?.useMaterial3, true);
    expect(materialApp.debugShowCheckedModeBanner, false);
    
    // Verify the primary color is in the purple range (derived from seed color)
    final primaryColor = materialApp.theme?.colorScheme.primary;
    expect(primaryColor, isNotNull);
    // The primary color should be purple-ish (derived from 0xFF6C5CE7)
    expect(primaryColor!.red, lessThan(150));
    expect(primaryColor.blue, greaterThan(200));
  });
}