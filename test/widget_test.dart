import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bazar_books/main.dart';

void main() {
  testWidgets('App loads and shows SplashScreen',
      (WidgetTester tester) async {
    
    await tester.pumpWidget(const MyApp());

    
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
