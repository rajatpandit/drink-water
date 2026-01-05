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
    // Use a gradient for the stroke to make it look "glowing" or dynamic
    final rect = Rect.fromCircle(center: center, radius: radius + 10);
    final gradient = SweepGradient(
      colors: [
        color.withOpacity(0.0),
        color,
        color.withOpacity(0.5),
        color,
        color.withOpacity(0.0),
      ],
      stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
      transform: GradientRotation(index * 0.5), // Rotate gradient per layer
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = index % 2 == 0 ? 4.0 : 2.0 // Alternating line weights
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final angleStep = (2 * pi) / petals;
    final rotationOffset = index % 2 == 0 ? 0.0 : (angleStep / 2);

    final path = Path();

    for (int i = 0; i < petals; i++) {
      final angle = (i * angleStep) + rotationOffset;
      
      final point = Offset(
        center.dx + radius * cos(angle),
        center.dy + radius * sin(angle),
      );

      if (index % 3 == 0) {
        // Star/Diamond shape
        final nextAngle = angle + (angleStep / 2);
        final innerPoint = Offset(
          center.dx + (radius * 0.8) * cos(nextAngle),
          center.dy + (radius * 0.8) * sin(nextAngle),
        );
        
        if (i == 0) path.moveTo(point.dx, point.dy);
        path.lineTo(innerPoint.dx, innerPoint.dy);
        
        // Draw decorative dots at tips
        canvas.drawCircle(point, 5.0, fillPaint..color = color.withOpacity(0.8));
      } else if (index % 3 == 1) {
        // Lotus Petals
        final nextAngle = ((i + 1) * angleStep) + rotationOffset;
        final nextPoint = Offset(
          center.dx + radius * cos(nextAngle),
          center.dy + radius * sin(nextAngle),
        );
        final controlPoint = Offset(
          center.dx + (radius * 1.3) * cos(angle + angleStep / 2),
          center.dy + (radius * 1.3) * sin(angle + angleStep / 2),
        );
        
        if (i == 0) path.moveTo(point.dx, point.dy);
        path.quadraticBezierTo(controlPoint.dx, controlPoint.dy, nextPoint.dx, nextPoint.dy);
        
        // Fill the petal
        final petalPath = Path()
          ..moveTo(point.dx, point.dy)
          ..quadraticBezierTo(controlPoint.dx, controlPoint.dy, nextPoint.dx, nextPoint.dy)
          ..close();
        canvas.drawPath(petalPath, fillPaint);
      } else {
        // Geometric lines/rays
        canvas.drawLine(center, point, paint..strokeWidth = 1.0);
        canvas.drawCircle(point, 3.0, paint..style = PaintingStyle.fill..color = color);
      }
    }

    if (index % 3 == 0) {
      path.close();
      canvas.drawPath(path, paint..style = PaintingStyle.stroke);
      canvas.drawPath(path, fillPaint);
    } else if (index % 3 == 1) {
      // Petals are already drawn in loop mostly, but stroke the outline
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
