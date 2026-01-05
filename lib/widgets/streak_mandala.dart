import 'dart:math';
import 'package:flutter/material.dart';

class StreakMandala extends StatelessWidget {
  final int streakCount;
  final double size;

  const StreakMandala({
    super.key,
    required this.streakCount,
    this.size = 100.0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: MandalaPainter(streakCount: streakCount),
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

    if (streakCount == 0) {
      final paint = Paint()
        ..color = Colors.blue.withOpacity(0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawCircle(center, maxRadius * 0.5, paint);
      return;
    }

    // Determine how many layers and petals based on streak
    final layers = (streakCount / 7).floor() + 1;
    final petalsPerLayer = 6 + (streakCount % 7);

    for (int l = 0; l < layers; l++) {
      final layerRadius = (maxRadius / layers) * (l + 1);
      final layerColor = Colors.blue.withOpacity(0.8 / (l + 1));
      
      _drawLayer(canvas, center, layerRadius, petalsPerLayer, layerColor);
    }
  }

  void _drawLayer(Canvas canvas, Offset center, double radius, int petals, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final angleStep = (2 * pi) / petals;

    for (int i = 0; i < petals; i++) {
      final angle = i * angleStep;
      final petalCenter = Offset(
        center.dx + radius * 0.7 * cos(angle),
        center.dy + radius * 0.7 * sin(angle),
      );
      
      canvas.drawCircle(petalCenter, radius * 0.3, paint);
      
      // Draw lines connecting to center for a more geometric look
      canvas.drawLine(center, petalCenter, paint..strokeWidth = 1);
    }
    
    canvas.drawCircle(center, radius * 0.1, paint..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant MandalaPainter oldDelegate) {
    return oldDelegate.streakCount != streakCount;
  }
}
