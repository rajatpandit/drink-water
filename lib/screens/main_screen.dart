import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_progress_indicator_v2/liquid_progress_indicator.dart';
import 'package:provider/provider.dart';
import 'package:water/models/water_tracker.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _animationController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _onTap(WaterTracker tracker) {
    if (tracker.currentIntake < tracker.dailyGoal) {
      tracker.incrementIntake();
      _animationController.forward().then((value) => _animationController.reverse());
      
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
          Center(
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
                  onTap: () => _onTap(tracker),
                  child: ScaleTransition(
                    key: const Key('splash_scale_transition'),
                    scale: _scaleAnimation,
                    child: SizedBox(
                      width: 240,
                      height: 240,
                      child: LiquidCircularProgressIndicator(
                        key: const Key('liquid_progress_indicator'),
                        value: tracker.progress,
                        valueColor: const AlwaysStoppedAnimation(Colors.blue),
                        backgroundColor: Colors.white,
                        borderColor: Colors.blue.shade100,
                        borderWidth: 5.0,
                        direction: Axis.vertical,
                        center: Text(
                          '${tracker.currentIntake} / ${tracker.dailyGoal} glasses',
                          key: const Key('intake_text_placeholder'),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                const Text('Tap to add water'),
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