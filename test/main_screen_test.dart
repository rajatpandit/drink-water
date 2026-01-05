import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/screens/main_screen.dart';

void main() {
  testWidgets('MainScreen has key UI elements', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => WaterTracker(),
        child: const MaterialApp(home: MainScreen()),
      ),
    );

    // Check for Circular Progress Placeholder
    expect(find.byKey(const Key('circular_progress_placeholder')), findsOneWidget);

    // Check for Intake Text Placeholder
    expect(find.byKey(const Key('intake_text_placeholder')), findsOneWidget);

    // Check for Settings Button (as an IconButton usually)
    expect(find.byType(IconButton), findsOneWidget);

    // Check for Streak Visualization Placeholder
    expect(find.byKey(const Key('streak_placeholder')), findsOneWidget);
  });
}
