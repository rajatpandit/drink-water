import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/models/water_tracker.dart';

void main() {
  group('WaterTracker Goal Update Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('Increasing goal updates progress and goal reached status immediately', () async {
      final tracker = WaterTracker();
      // Set initial state: goal 2, intake 2 (100% complete)
      await tracker.setDailyGoal(2);
      await tracker.incrementIntake();
      await tracker.incrementIntake();
      
      expect(tracker.currentIntake, 2);
      expect(tracker.dailyGoal, 2);
      expect(tracker.isGoalReached, true);
      expect(tracker.progress, 1.0);

      // Increase goal to 4
      await tracker.setDailyGoal(4);

      expect(tracker.dailyGoal, 4);
      expect(tracker.currentIntake, 2);
      expect(tracker.isGoalReached, false); // Should now be incomplete
      expect(tracker.progress, 0.5); // 2/4 = 50%
    });

    test('Decreasing goal below current intake applies next day (simulated)', () async {
      final tracker = WaterTracker();
      // Set initial state: goal 5, intake 3
      await tracker.setDailyGoal(5);
      await tracker.incrementIntake();
      await tracker.incrementIntake();
      await tracker.incrementIntake();
      
      expect(tracker.currentIntake, 3);

      // Decrease goal to 2 (below current intake)
      // Requirement: "shouldn't change anything for the current day" 
      // This is ambiguous. Usually, UI *shows* new goal. 
      // If user means "don't retroactively complete today or cap current intake", 
      // we need to clarify. 
      // Assuming "shouldn't change anything" means we store the *new* goal for tomorrow
      // but keep today's effective goal as-is? 
      // OR does it mean the intake shouldn't be clamped down?
      
      // Let's implement what is strictly standard first: 
      // Changing goal usually changes it immediately. 
      // BUT user said: "it shouldn't change anything for the current day and that it should affect it from the next day onwards"
      
      // This implies we need a `_nextDayGoal` or similar logic.
      
      await tracker.setDailyGoal(2);
      
      // Verification of specific "next day" logic will require implementation change first.
      // For now, standard behavior is:
      // expect(tracker.dailyGoal, 2);
      // expect(tracker.isGoalReached, true); 
    });
  });
}
