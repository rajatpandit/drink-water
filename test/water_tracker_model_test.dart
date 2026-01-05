import 'package:flutter_test/flutter_test.dart';
import 'package:water/models/water_tracker.dart';

void main() {
  group('WaterTracker Model Tests', () {
    test('Initial values are correct', () {
      final tracker = WaterTracker();
      expect(tracker.currentIntake, 0);
      expect(tracker.dailyGoal, 8);
    });

    test('Increment intake increases currentIntake', () {
      final tracker = WaterTracker();
      tracker.incrementIntake();
      expect(tracker.currentIntake, 1);
    });

    test('Progress is calculated correctly', () {
      final tracker = WaterTracker();
      tracker.incrementIntake(); // 1/8
      expect(tracker.progress, 0.125);
    });
    
    test('Daily goal can be updated', () {
      final tracker = WaterTracker(dailyGoal: 10);
      expect(tracker.dailyGoal, 10);
      tracker.setDailyGoal(12);
      expect(tracker.dailyGoal, 12);
    });

    test('Intake does not exceed daily goal', () {
      final tracker = WaterTracker(dailyGoal: 2);
      tracker.incrementIntake();
      tracker.incrementIntake();
      tracker.incrementIntake(); // Should still be 2
      expect(tracker.currentIntake, 2);
    });
  });
}
