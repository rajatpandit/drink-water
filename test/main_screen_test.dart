import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_progress_indicator_v2/liquid_progress_indicator.dart';
import 'package:provider/provider.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/screens/main_screen.dart';
import 'package:water/widgets/streak_mandala.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('MainScreen has key UI elements', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => WaterTracker(),
        child: const MaterialApp(home: MainScreen()),
      ),
    );

    // Check for Liquid Progress Indicator
    expect(find.byType(LiquidCircularProgressIndicator), findsOneWidget);

    // Check for Intake Text Placeholder
    expect(find.byKey(const Key('intake_text_placeholder')), findsOneWidget);

    // Check for Settings Button
    expect(find.byType(IconButton), findsOneWidget);

    // Check for Streak Mandala
    expect(find.byType(StreakMandala), findsOneWidget);
  });
}
