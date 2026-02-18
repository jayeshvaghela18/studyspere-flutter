import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:studyphare/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: StudySphereApp()));

    // Verify that logic for auth check runs (initially loading)
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Pump to settle async auth check (mocked to null/login)
    await tester.pump();

    // Should see Login Screen
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
