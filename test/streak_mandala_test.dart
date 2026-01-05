import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:water/widgets/streak_mandala.dart';

void main() {
  testWidgets('StreakMandala renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: StreakMandala(streakCount: 5),
          ),
        ),
      ),
    );

    expect(find.byType(StreakMandala), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
  });

  testWidgets('StreakMandala updates when streakCount changes', (WidgetTester tester) async {
    int streak = 5;
    
    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return MaterialApp(
            home: Scaffold(
              body: Center(
                child: Column(
                  children: [
                    StreakMandala(streakCount: streak),
                    ElevatedButton(
                      onPressed: () => setState(() => streak = 10),
                      child: const Text('Update Streak'),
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
    
    await tester.tap(find.text('Update Streak'));
    await tester.pump();
    
    // Check that it still exists after update
    expect(find.byType(StreakMandala), findsOneWidget);
  });
}
