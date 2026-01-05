import 'dart:math';
import 'package:flutter/material.dart';

class StreakMandala extends StatefulWidget {
  final int streakCount;
  final int currentIntake;
  final int dailyGoal;
  final int visualSeed;
  final double size;

  const StreakMandala({
    super.key,
    required this.streakCount,
    required this.currentIntake,
    required this.dailyGoal,
    required this.visualSeed,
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
      duration: const Duration(seconds: 30), // Slower rotation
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
    final brightness = Theme.of(context).brightness;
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
              visualSeed: widget.visualSeed,
              brightness: brightness,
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
  final int visualSeed;
  final Brightness brightness;

  MandalaPainter({
    required this.streakCount,
    required this.currentIntake,
    required this.dailyGoal,
    required this.visualSeed,
    required this.brightness,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;
    // Area clear for the central water indicator (reduced further for 150 circle)
    final innerRadius = maxRadius * 0.35; 

    final random = Random(visualSeed);

    final isDark = brightness == Brightness.dark;

    // Palette: Bold & Colorful - Adjusted for theme
    final List<Color> palette = isDark 
      ? [
          Colors.cyanAccent,
          Colors.orangeAccent,
          Colors.pinkAccent,
          Colors.lightGreenAccent,
          Colors.purpleAccent,
          Colors.yellowAccent,
        ]
      : [
          Colors.blue.shade700,
          Colors.orange.shade700,
          Colors.pink.shade700,
          Colors.teal.shade700,
          Colors.deepPurple.shade700,
          Colors.amber.shade800,
        ];

    int totalSteps = dailyGoal > 0 ? dailyGoal : 1;
    
    for (int i = 0; i < currentIntake; i++) {
      if (i >= totalSteps) break;

      double progress = (i + 1) / totalSteps;
      double layerRadius = innerRadius + (maxRadius - innerRadius) * progress;
      
      double radiusVariation = random.nextDouble() * 15.0; 
      int petals = 8 + (streakCount % 8) + (i * 2);
      Color layerColor = palette[i % palette.length].withOpacity(isDark ? 0.8 : 0.6);
      
      _drawArtisticLayer(canvas, center, layerRadius + radiusVariation, petals, layerColor, i, random);
    }
  }

  void _drawArtisticLayer(Canvas canvas, Offset center, double radius, int petals, Color color, int index, Random random) {
    final rect = Rect.fromCircle(center: center, radius: radius + 10);
    final gradient = SweepGradient(
      colors: [color.withOpacity(0.0), color, color.withOpacity(0.5), color, color.withOpacity(0.0)],
      stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
      transform: GradientRotation(index * 0.5),
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = index % 2 == 0 ? 3.0 : 1.5
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final angleStep = (2 * pi) / petals;
    final rotationOffset = index % 2 == 0 ? 0.0 : (angleStep / 2);

    final path = Path();

    for (int i = 0; i < petals; i++) {
      // Add a bit of jitter/randomness to the angle and radius per petal
      // This is "retained" because Random(visualSeed) produces the same sequence
      double jitter = (random.nextDouble() - 0.5) * 0.1; 
      double radiusJitter = (random.nextDouble() - 0.5) * 10.0;
      
      final angle = (i * angleStep) + rotationOffset + jitter;
      final currentRadius = radius + radiusJitter;
      
      final point = Offset(
        center.dx + currentRadius * cos(angle),
        center.dy + currentRadius * sin(angle),
      );

      if (index % 3 == 0) {
        final nextAngle = angle + (angleStep / 2);
        final innerPoint = Offset(center.dx + (currentRadius * 0.85) * cos(nextAngle), center.dy + (currentRadius * 0.85) * sin(nextAngle));
        if (i == 0) path.moveTo(point.dx, point.dy);
        path.lineTo(innerPoint.dx, innerPoint.dy);
        canvas.drawCircle(point, 4.0, fillPaint..color = color.withOpacity(0.6));
      } else if (index % 3 == 1) {
        final nextAngle = ((i + 1) * angleStep) + rotationOffset;
        final nextPoint = Offset(center.dx + currentRadius * cos(nextAngle), center.dy + currentRadius * sin(nextAngle));
        final controlPoint = Offset(center.dx + (currentRadius * (1.2 + random.nextDouble() * 0.2)) * cos(angle + angleStep / 2), center.dy + (currentRadius * (1.2 + random.nextDouble() * 0.2)) * sin(angle + angleStep / 2));
        if (i == 0) path.moveTo(point.dx, point.dy);
        path.quadraticBezierTo(controlPoint.dx, controlPoint.dy, nextPoint.dx, nextPoint.dy);
      } else {
        canvas.drawLine(center, point, paint..strokeWidth = 0.8);
        canvas.drawCircle(point, 3.0, paint..style = PaintingStyle.fill..color = color);
      }
    }

    if (index % 3 == 0) {
      path.close();
      canvas.drawPath(path, paint..style = PaintingStyle.stroke);
    } else if (index % 3 == 1) {
      canvas.drawPath(path, paint..style = PaintingStyle.stroke);
    }
  }

  @override
  bool shouldRepaint(covariant MandalaPainter oldDelegate) {
    return oldDelegate.currentIntake != currentIntake ||
           oldDelegate.streakCount != streakCount ||
           oldDelegate.dailyGoal != dailyGoal ||
           oldDelegate.visualSeed != visualSeed;
  }
}