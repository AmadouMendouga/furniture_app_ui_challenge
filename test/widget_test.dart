import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:furnitures_app/main.dart';
import 'package:furnitures_app/pages/home/home_page.dart';

void main() {
  testWidgets('App launches and shows the home page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(HomePage), findsOneWidget);
  });
}
