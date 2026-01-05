import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_progress_indicator_v2/liquid_progress_indicator.dart';
import 'package:provider/provider.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/widgets/streak_mandala.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _onTap(WaterTracker tracker) {
    if (tracker.currentIntake < tracker.dailyGoal) {
      tracker.incrementIntake();
      
      if (tracker.currentIntake == tracker.dailyGoal) {
        _confettiController.play();
      }
    }
  }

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
      body: Stack(
        children: [
          // Aura Layer (Mandala) - Centered
          Center(
            child: SizedBox(
              width: 320,
              height: 320,
              child: StreakMandala(
                streakCount: tracker.streakCount,
                currentIntake: tracker.currentIntake,
                dailyGoal: tracker.dailyGoal,
                visualSeed: tracker.visualSeed,
                size: 320,
              ),
            ),
          ),
          
          // Foreground Layer (Water Circle) - Centered
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  key: const Key('circular_progress_tap_area'),
                  onTap: () => _onTap(tracker),
                  child: SizedBox(
                    width: 150, // Reduced from 180
                    height: 150, // Reduced from 180
                    child: LiquidCircularProgressIndicator(
                      key: const Key('liquid_progress_indicator'),
                      value: tracker.progress,
                      valueColor: const AlwaysStoppedAnimation(Colors.blue),
                      backgroundColor: Colors.white,
                      borderColor: Colors.blue.shade100,
                      borderWidth: 3.0,
                      direction: Axis.vertical,
                      center: Text(
                        '${tracker.currentIntake} / ${tracker.dailyGoal}',
                        key: const Key('intake_text_placeholder'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 48), // Increased spacing
                // Secondary Info Card
                AnimatedOpacity(
                  duration: const Duration(seconds: 3),
                  opacity: tracker.isGoalReached ? 0.0 : 1.0,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      child: Column(
                        children: [
                          Text(
                            '${tracker.streakCount} Day Streak',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Tap to hydrate',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          Align(
            alignment: Alignment.center,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple
              ],
            ),
          ),
        ],
      ),
    );
  }
}
