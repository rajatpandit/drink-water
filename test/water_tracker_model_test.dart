import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/models/water_tracker.dart';

void main() {
  group('WaterTracker Model Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('Initial values are correct', () {
      final tracker = WaterTracker();
      expect(tracker.currentIntake, 0);
      expect(tracker.dailyGoal, 8);
    });

    test('Increment intake increases currentIntake', () async {
      final tracker = WaterTracker();
      await tracker.incrementIntake();
      expect(tracker.currentIntake, 1);
    });

    test('Progress is calculated correctly', () async {
      final tracker = WaterTracker();
      await tracker.incrementIntake(); // 1/8
      expect(tracker.progress, 0.125);
    });
    
    test('Daily goal can be updated', () async {
      final tracker = WaterTracker(dailyGoal: 10);
      expect(tracker.dailyGoal, 10);
      await tracker.setDailyGoal(12);
      expect(tracker.dailyGoal, 12);
    });

    test('Intake does not exceed daily goal', () async {
      final tracker = WaterTracker(dailyGoal: 2);
      await tracker.incrementIntake();
      await tracker.incrementIntake();
      await tracker.incrementIntake(); // Should still be 2
      expect(tracker.currentIntake, 2);
    });

    test('Streak count management', () async {
      final tracker = WaterTracker(streakCount: 5);
      expect(tracker.streakCount, 5);
      await tracker.incrementStreak();
      expect(tracker.streakCount, 6);
      await tracker.setStreakCount(10);
      expect(tracker.streakCount, 10);
    });

    test('Automatically increments streak when goal is reached', () async {
      final tracker = WaterTracker(dailyGoal: 2);
      expect(tracker.streakCount, 0);
      await tracker.incrementIntake();
      expect(tracker.streakCount, 0);
      await tracker.incrementIntake(); // Goal reached
      expect(tracker.streakCount, 1);
      await tracker.incrementIntake(); // Should not increment again
      expect(tracker.streakCount, 1);
    });
  });
}