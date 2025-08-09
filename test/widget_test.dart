import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/main.dart';  // Change this to your actual project import
import 'package:weather_app/weather_page.dart'; // Import your WeatherPage widget

void main() {
  testWidgets('MyApp loads WeatherPage', (WidgetTester tester) async {
    // Build the widget tree with MyApp
    await tester.pumpWidget(MyApp());

    // Verify that WeatherPage widget is present in the widget tree
    expect(find.byType(WeatherPage), findsOneWidget);

    // You can add more tests here, like checking for specific text or widgets inside WeatherPage
  });
}
