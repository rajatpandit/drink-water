import 'package:flutter/foundation.dart';

class WaterTracker extends ChangeNotifier {
  int _currentIntake = 0;
  int _dailyGoal = 8;

  WaterTracker({int? dailyGoal}) {
    if (dailyGoal != null) {
      _dailyGoal = dailyGoal;
    }
  }

  int get currentIntake => _currentIntake;
  int get dailyGoal => _dailyGoal;

  double get progress => _currentIntake / _dailyGoal;

  bool get isGoalReached => _currentIntake >= _dailyGoal;

  void incrementIntake() {
    if (_currentIntake < _dailyGoal) {
      _currentIntake++;
      notifyListeners();
    }
  }

  void setDailyGoal(int goal) {
    _dailyGoal = goal;
    notifyListeners();
  }

  void resetIntake() {
    _currentIntake = 0;
    notifyListeners();
  }
}
