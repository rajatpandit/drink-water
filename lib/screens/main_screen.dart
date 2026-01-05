import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:water/models/water_tracker.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tracker = context.watch<WaterTracker>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Tracker'),
        actions: [
          IconButton(
            key: const Key('settings_button'),
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Streak',
              key: Key('streak_placeholder'),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              key: const Key('circular_progress_tap_area'),
              onTap: () => tracker.incrementIntake(),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: CircularProgressIndicator(
                      key: const Key('circular_progress_indicator'),
                      value: tracker.progress,
                      strokeWidth: 10,
                      backgroundColor: Colors.blue.withOpacity(0.1),
                    ),
                  ),
                  Container(
                    key: const Key('circular_progress_placeholder'),
                    width: 200,
                    height: 200,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${tracker.currentIntake} / ${tracker.dailyGoal} glasses',
                        key: const Key('intake_text_placeholder'),
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const Text('Tap to add water'),
          ],
        ),
      ),
    );
  }
}