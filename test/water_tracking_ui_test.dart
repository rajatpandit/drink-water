import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/screens/main_screen.dart';

void main() {
  testWidgets('MainScreen reflects WaterTracker state', (WidgetTester tester) async {
    final waterTracker = WaterTracker(dailyGoal: 8);

    await tester.pumpWidget(
      ChangeNotifierProvider<WaterTracker>.value(
        value: waterTracker,
        child: const MaterialApp(home: MainScreen()),
      ),
    );

    // Initial state
    expect(find.text('0 / 8 glasses'), findsOneWidget);

    // Increment and check UI
    waterTracker.incrementIntake();
    await tester.pump();
    expect(find.text('1 / 8 glasses'), findsOneWidget);

    // Change goal and check UI
    waterTracker.setDailyGoal(10);
    await tester.pump();
    expect(find.text('1 / 10 glasses'), findsOneWidget);

    // Tap circular progress to increment
    await tester.tap(find.byKey(const Key('circular_progress_tap_area')));
    await tester.pump();
    expect(find.text('2 / 10 glasses'), findsOneWidget);
  });
}
