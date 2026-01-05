import 'dart:math';
import 'package:flutter/material.dart';

class StreakMandala extends StatefulWidget {
  final int streakCount;
  final int currentIntake;
  final int dailyGoal;
  final double size;

  const StreakMandala({
    super.key,
    required this.streakCount,
    required this.currentIntake,
    required this.dailyGoal,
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
      duration: const Duration(seconds: 10),
    );
    _checkGoal();
  }

  @override
  void didUpdateWidget(StreakMandala oldWidget) {
    super.didUpdateWidget(oldWidget);
    _checkGoal();
  }

  void _checkGoal() {
    if (widget.currentIntake >= widget.dailyGoal && widget.dailyGoal > 0) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      if (_controller.isAnimating) {
        _controller.stop();
        _controller.reset();
      }
    }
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
            painter: MandalaPainter(
              streakCount: widget.streakCount,
              currentIntake: widget.currentIntake,
              dailyGoal: widget.dailyGoal,
            ),
          ),
        );
      },
    );
  }
}

class MandalaPainter extends CustomPainter {
  final int streakCount;
  final int currentIntake;
  final int dailyGoal;

  MandalaPainter({
    required this.streakCount,
    required this.currentIntake,
    required this.dailyGoal,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;
    // Area clear for the central water indicator
    final innerRadius = maxRadius * 0.45; 

    // Palette: Bold & Colorful
    final List<Color> palette = [
      Colors.deepOrangeAccent,
      Colors.amber,
      Colors.teal,
      Colors.purpleAccent,
      Colors.pinkAccent,
      Colors.cyan,
    ];

    // Determine total layers based on goal (or streak if we want infinite growth)
    // Here we map 1 intake = 1 layer expansion or complexity step
    int totalSteps = dailyGoal > 0 ? dailyGoal : 1;
    
    // Draw background guide (faint)
    final guidePaint = Paint()
      ..color = Colors.grey.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, maxRadius, guidePaint);

    // Draw active layers based on currentIntake
    for (int i = 0; i < currentIntake; i++) {
      if (i >= totalSteps) break; // Cap visualization at goal usually, or let it overflow

      double progress = (i + 1) / totalSteps;
      
      // Radius expands outward
      double layerRadius = innerRadius + (maxRadius - innerRadius) * progress;
      
      // Complexity (petals) increases with streak
      int petals = 8 + (streakCount % 12) + (i * 2);
      
      // Color cycles through palette
      Color layerColor = palette[i % palette.length].withOpacity(0.8);
      
      _drawArtisticLayer(canvas, center, layerRadius, petals, layerColor, i);
    }
  }

  void _drawArtisticLayer(Canvas canvas, Offset center, double radius, int petals, Color color, int index) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0; // Bold strokes

    final fillPaint = Paint()
      ..color = color.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    final angleStep = (2 * pi) / petals;
    
    // Shift rotation for alternating layers for artistic effect
    final rotationOffset = index % 2 == 0 ? 0.0 : (angleStep / 2);

    final path = Path();

    for (int i = 0; i < petals; i++) {
      final angle = (i * angleStep) + rotationOffset;
      
      final point = Offset(
        center.dx + radius * cos(angle),
        center.dy + radius * sin(angle),
      );

      // Draw stylized petal/geometry
      if (index % 3 == 0) {
        // Dot layer
        canvas.drawCircle(point, 6.0, fillPaint);
        canvas.drawCircle(point, 6.0, paint..style = PaintingStyle.stroke);
      } else if (index % 3 == 1) {
        // Arc layer connecting points
        final nextAngle = ((i + 1) * angleStep) + rotationOffset;
        final nextPoint = Offset(
          center.dx + radius * cos(nextAngle),
          center.dy + radius * sin(nextAngle),
        );
        // Quadratic bezier for petal shape
        final controlPoint = Offset(
          center.dx + (radius * 1.2) * cos(angle + angleStep / 2),
          center.dy + (radius * 1.2) * sin(angle + angleStep / 2),
        );
        path.moveTo(point.dx, point.dy);
        path.quadraticBezierTo(controlPoint.dx, controlPoint.dy, nextPoint.dx, nextPoint.dy);
      } else {
        // Spikes
        canvas.drawLine(center, point, paint..strokeWidth = 1.5);
        canvas.drawCircle(point, 4.0, paint..style = PaintingStyle.fill);
      }
    }

    if (index % 3 == 1) {
      canvas.drawPath(path, paint..style = PaintingStyle.stroke);
    }
  }

  @override
  bool shouldRepaint(covariant MandalaPainter oldDelegate) {
    return oldDelegate.currentIntake != currentIntake ||
           oldDelegate.streakCount != streakCount ||
           oldDelegate.dailyGoal != dailyGoal;
  }
}
