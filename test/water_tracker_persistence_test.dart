import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/models/water_tracker.dart';

void main() {
  group('WaterTracker Persistence Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('Saves and loads daily goal', () async {
      final tracker = WaterTracker();
      await tracker.setDailyGoal(12);
      
      final newTracker = WaterTracker();
      await newTracker.loadSettings();
      expect(newTracker.dailyGoal, 12);
    });

    test('Saves and loads current intake', () async {
      final tracker = WaterTracker();
      await tracker.incrementIntake();
      await tracker.incrementIntake();
      
      final newTracker = WaterTracker();
      await newTracker.loadSettings();
      expect(newTracker.currentIntake, 2);
    });

    test('Saves and loads streak count', () async {
      final tracker = WaterTracker();
      await tracker.setStreakCount(7);
      
      final newTracker = WaterTracker();
      await newTracker.loadSettings();
      expect(newTracker.streakCount, 7);
    });

    test('Saves and loads reminders enabled', () async {
      final tracker = WaterTracker();
      await tracker.setRemindersEnabled(false);
      
      final newTracker = WaterTracker();
      await newTracker.loadSettings();
      expect(newTracker.remindersEnabled, false);
    });
  });
}
