import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_delivery_app/pages/signIn_screen.dart';

void main() {
  testWidgets('signin screen renders without layout overflow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SigninScreen()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Login'), findsOneWidget);
  });
}

