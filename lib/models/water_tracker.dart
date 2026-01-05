import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WaterTracker extends ChangeNotifier {
  static const String _keyIntake = 'water_intake';
  static const String _keyGoal = 'water_goal';
  static const String _keyNextDayGoal = 'water_next_day_goal';
  static const String _keyStreak = 'water_streak';
  static const String _keyLastDate = 'water_last_date';
  static const String _keyGoalReachedToday = 'water_goal_reached_today';
  static const String _keyReminders = 'water_reminders';
  static const String _keyVisualSeed = 'water_visual_seed';

  int _currentIntake = 0;
  int _dailyGoal = 8;
  int _nextDayGoal = 0;
  int _streakCount = 0;
  int _visualSeed = 0;
  bool _isGoalReachedToday = false;
  bool _remindersEnabled = true;

  WaterTracker({int? dailyGoal, int? streakCount}) {
    if (dailyGoal != null) {
      _dailyGoal = dailyGoal;
    }
    if (streakCount != null) {
      _streakCount = streakCount;
    }
  }

  int get currentIntake => _currentIntake;
  int get dailyGoal => _dailyGoal;
  int get streakCount => _streakCount;
  int get visualSeed => _visualSeed;
  bool get remindersEnabled => _remindersEnabled;

  double get progress => _dailyGoal > 0 ? _currentIntake / _dailyGoal : 0.0;

  bool get isGoalReached => _currentIntake >= _dailyGoal;

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _currentIntake = prefs.getInt(_keyIntake) ?? 0;
    _dailyGoal = prefs.getInt(_keyGoal) ?? 8;
    _nextDayGoal = prefs.getInt(_keyNextDayGoal) ?? 0;
    _streakCount = prefs.getInt(_keyStreak) ?? 0;
    _isGoalReachedToday = prefs.getBool(_keyGoalReachedToday) ?? false;
    _remindersEnabled = prefs.getBool(_keyReminders) ?? true;
    _visualSeed = prefs.getInt(_keyVisualSeed) ?? 0;

    if (_visualSeed == 0) {
      _visualSeed = DateTime.now().millisecondsSinceEpoch;
      await prefs.setInt(_keyVisualSeed, _visualSeed);
    }
    
    // Simple logic to reset intake if day has changed (very basic)
    final lastDateStr = prefs.getString(_keyLastDate);
    final todayStr = DateTime.now().toIso8601String().split('T')[0];
    
    if (lastDateStr != null && lastDateStr != todayStr) {
      // Apply pending goal change if any
      if (_nextDayGoal > 0) {
        _dailyGoal = _nextDayGoal;
        await prefs.setInt(_keyGoal, _dailyGoal);
        await prefs.setInt(_keyNextDayGoal, 0); // Clear pending
        _nextDayGoal = 0;
      }

      // Check if goal was reached yesterday to maintain streak
      if (!_isGoalReachedToday) {
        _streakCount = 0; // Reset streak if goal wasn't reached yesterday
        await prefs.setInt(_keyStreak, 0);
      }

      _currentIntake = 0;
      _isGoalReachedToday = false;
      await prefs.setInt(_keyIntake, 0);
      await prefs.setBool(_keyGoalReachedToday, false);
      await prefs.setString(_keyLastDate, todayStr);
    } else if (lastDateStr == null) {
      await prefs.setString(_keyLastDate, todayStr);
    }
    
    notifyListeners();
  }

  Future<void> setRemindersEnabled(bool enabled) async {
    _remindersEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyReminders, _remindersEnabled);
    notifyListeners();
  }

  Future<void> incrementIntake() async {
    // Check against the *active* daily goal
    if (_currentIntake < _dailyGoal) {
      _currentIntake++;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_keyIntake, _currentIntake);
      
      if (_currentIntake >= _dailyGoal && !_isGoalReachedToday) {
        _isGoalReachedToday = true;
        await prefs.setBool(_keyGoalReachedToday, true);
        await incrementStreak();
      }
      
      notifyListeners();
    }
  }

  Future<void> setStreakCount(int count) async {
    _streakCount = count;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyStreak, _streakCount);
    notifyListeners();
  }

  Future<void> incrementStreak() async {
    _streakCount++;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyStreak, _streakCount);
    notifyListeners();
  }

  Future<void> setDailyGoal(int goal) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Logic: If new goal is less than current intake, postpone it.
    // Otherwise, apply immediately.
    if (goal < _currentIntake) {
      // Defer to next day
      _nextDayGoal = goal;
      await prefs.setInt(_keyNextDayGoal, goal);
      // Do NOT update _dailyGoal now
    } else {
      // Apply immediately
      _dailyGoal = goal;
      await prefs.setInt(_keyGoal, _dailyGoal);
      // If we are applying immediately, clear pending
      if (_nextDayGoal > 0) {
        _nextDayGoal = 0;
        await prefs.setInt(_keyNextDayGoal, 0);
      }
    }
    notifyListeners();
  }

  Future<void> resetIntake() async {
    _currentIntake = 0;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyIntake, 0);
    notifyListeners();
  }
}