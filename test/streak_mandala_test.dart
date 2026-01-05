import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:water/widgets/streak_mandala.dart';

void main() {
  testWidgets('StreakMandala renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: StreakMandala(
              streakCount: 5,
              currentIntake: 2,
              dailyGoal: 8,
              visualSeed: 12345,
            ),
          ),
        ),
      ),
    );

    expect(find.byType(StreakMandala), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
  });

  testWidgets('StreakMandala updates when intake changes', (WidgetTester tester) async {
    int intake = 2;
    
    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return MaterialApp(
            home: Scaffold(
              body: Center(
                child: Column(
                  children: [
                    StreakMandala(
                      streakCount: 5,
                      currentIntake: intake,
                      dailyGoal: 8,
                      visualSeed: 12345,
                    ),
                    ElevatedButton(
                      onPressed: () => setState(() => intake = 3),
                      child: const Text('Drink Water'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );

    expect(find.byType(StreakMandala), findsOneWidget);
    
    await tester.tap(find.text('Drink Water'));
    await tester.pump();
    
    expect(find.byType(StreakMandala), findsOneWidget);
  });
}
