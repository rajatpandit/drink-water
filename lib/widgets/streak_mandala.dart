import 'dart:math';
import 'package:flutter/material.dart';

class StreakMandala extends StatefulWidget {
  final int streakCount;
  final double size;

  const StreakMandala({
    super.key,
    required this.streakCount,
    this.size = 300.0,
  });

  @override
  State<StreakMandala> createState() => _StreakMandalaState();
}

class _StreakMandalaState extends State<StreakMandala> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * pi,
          child: CustomPaint(
            size: Size(widget.size, widget.size),
            painter: MandalaPainter(streakCount: widget.streakCount),
          ),
        );
      },
    );
  }
}

class MandalaPainter extends CustomPainter {
  final int streakCount;

  MandalaPainter({required this.streakCount});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;
    
    // Clear zone for the water circle (approx 120 radius for 240 width)
    final innerClearZone = maxRadius * 0.75; 

    if (streakCount == 0) {
      // Draw nothing or a faint guide if streak is 0
      return;
    }

    final layers = (streakCount / 5).floor() + 1;
    final petalsBase = 8 + (streakCount % 5);

    for (int l = 0; l < layers; l++) {
      // Start drawing outside the clear zone
      final layerRadius = innerClearZone + ((maxRadius - innerClearZone) / layers) * l;
      final layerColor = Colors.teal.withOpacity(0.4 - (l * 0.05));
      
      _drawLayer(canvas, center, layerRadius, petalsBase + (l * 2), layerColor);
    }
  }

  void _drawLayer(Canvas canvas, Offset center, double radius, int petals, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final angleStep = (2 * pi) / petals;

    for (int i = 0; i < petals; i++) {
      final angle = i * angleStep;
      // Draw petals radiating outward
      final petalCenter = Offset(
        center.dx + radius * cos(angle),
        center.dy + radius * sin(angle),
      );
      
      canvas.drawCircle(petalCenter, 10, paint);
      canvas.drawLine(center, petalCenter, paint..strokeWidth = 1.5);
    }
  }

  @override
  bool shouldRepaint(covariant MandalaPainter oldDelegate) {
    return oldDelegate.streakCount != streakCount;
  }
}