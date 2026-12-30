import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A round "warranty seal" gauge. The coloured arc shows how much of the
/// warranty is left. This is the signature element of the app.
class SealRing extends StatelessWidget {
  const SealRing({
    super.key,
    required this.progress,
    required this.color,
    required this.trackColor,
    this.size = 64,
    this.strokeWidth = 6,
    this.ticks = false,
    this.child,
  });

  final double progress; // 0.0 to 1.0
  final Color color;
  final Color trackColor;
  final double size;
  final double strokeWidth;
  final bool ticks; // small marks inside the ring, like a stamp edge
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _SealPainter(
          progress: progress,
          color: color,
          trackColor: trackColor,
          strokeWidth: strokeWidth,
          ticks: ticks,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _SealPainter extends CustomPainter {
  _SealPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
    required this.ticks,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;
  final bool ticks;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;

    final track = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, track);

    if (progress > 0) {
      final arc = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        arc,
      );
    }

    if (ticks) {
      final tick = Paint()
        ..color = trackColor
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round;
      final outer = radius - strokeWidth * 1.6;
      final inner = outer - 5;
      for (var i = 0; i < 60; i++) {
        final angle = 2 * math.pi * i / 60;
        canvas.drawLine(
          center + Offset(math.cos(angle) * inner, math.sin(angle) * inner),
          center + Offset(math.cos(angle) * outer, math.sin(angle) * outer),
          tick,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_SealPainter old) =>
      old.progress != progress ||
      old.color != color ||
      old.trackColor != trackColor ||
      old.strokeWidth != strokeWidth ||
      old.ticks != ticks;
}
