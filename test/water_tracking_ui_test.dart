import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/screens/main_screen.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('MainScreen reflects WaterTracker state', (WidgetTester tester) async {
    final waterTracker = WaterTracker(dailyGoal: 2); // Small goal for testing

    await tester.pumpWidget(
      ChangeNotifierProvider<WaterTracker>.value(
        value: waterTracker,
        child: const MaterialApp(home: MainScreen()),
      ),
    );

    // Initial state
    expect(find.text('0 / 2 glasses'), findsOneWidget);

    // Tap to increment
    await tester.tap(find.byKey(const Key('circular_progress_tap_area')));
    await tester.pump();
    expect(find.text('1 / 2 glasses'), findsOneWidget);

    // Tap again to reach goal
    await tester.tap(find.byKey(const Key('circular_progress_tap_area')));
    await tester.pump();
    expect(find.text('2 / 2 glasses'), findsOneWidget);

    // Verify confetti widget is present
    expect(find.byType(ConfettiWidget), findsOneWidget);

    // Verify streak label opacity
    final animatedOpacityFinder = find.byType(AnimatedOpacity);
    expect(animatedOpacityFinder, findsOneWidget);
    final AnimatedOpacity animatedOpacity = tester.widget(animatedOpacityFinder);
    expect(animatedOpacity.opacity, 0.0);

    // Tap again, should NOT increment further
    await tester.tap(find.byKey(const Key('circular_progress_tap_area')));
    await tester.pump();
    expect(find.text('2 / 2 glasses'), findsOneWidget);
  });
}