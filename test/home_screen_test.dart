import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_delivery_app/pages/home_screen.dart';

void main() {
  testWidgets('home screen renders the reference structure without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(430, 932);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('LOCATION'), findsOneWidget);
    expect(find.text('46 Larkow, London'), findsOneWidget);
    expect(find.text('Search Restaurant'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);

    final firstCard = find.byKey(const ValueKey('home-food-card-1'));
    final secondCard = find.byKey(const ValueKey('home-food-card-2'));

    expect(firstCard, findsOneWidget);
    expect(secondCard, findsOneWidget);

    final firstRect = tester.getRect(firstCard);
    final secondRect = tester.getRect(secondCard);

    expect(firstRect.left, greaterThanOrEqualTo(0));
    expect(secondRect.right, lessThanOrEqualTo(430));
    expect(firstRect.right, lessThan(secondRect.left));
    expect(firstRect.top, equals(secondRect.top));
  });
}

