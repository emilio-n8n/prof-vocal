import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme.dart';

class VoiceRingWidget extends StatefulWidget {
  final bool isActive;

  const VoiceRingWidget({super.key, required this.isActive});

  @override
  State<VoiceRingWidget> createState() => _VoiceRingWidgetState();
}

class _VoiceRingWidgetState extends State<VoiceRingWidget>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _rotationController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _rotationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    if (widget.isActive) {
      _pulseController.repeat(reverse: true);
      _rotationController.repeat();
    }
  }

  @override
  void didUpdateWidget(VoiceRingWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive) {
      if (widget.isActive) {
        _pulseController.repeat(reverse: true);
        _rotationController.repeat();
      } else {
        _pulseController.stop();
        _rotationController.stop();
      }
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: AnimatedBuilder(
        animation: Listenable.merge([_pulseAnimation, _rotationController]),
        builder: (context, child) {
          return CustomPaint(
            painter: _VoiceRingPainter(
              pulseValue: _pulseAnimation.value,
              rotationValue: _rotationController.value,
              isActive: widget.isActive,
            ),
            child: Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: FluxTheme.accent.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.hearing,
                  color: FluxTheme.accent,
                  size: 36,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _VoiceRingPainter extends CustomPainter {
  final double pulseValue;
  final double rotationValue;
  final bool isActive;

  _VoiceRingPainter({
    required this.pulseValue,
    required this.rotationValue,
    required this.isActive,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = size.width * 0.35;

    if (!isActive) {
      // Draw static rings when not active
      final paint = Paint()
        ..color = FluxTheme.border
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      canvas.drawCircle(center, baseRadius, paint);
      canvas.drawCircle(center, baseRadius + 20, paint);
      return;
    }

    // Draw pulsing rings when active
    for (int i = 0; i < 3; i++) {
      final ringOffset = i * 0.33;
      final ringProgress = (rotationValue + ringOffset) % 1.0;

      // Create gaps in the ring
      final startAngle = ringProgress * 2 * math.pi;
      final sweepAngle = math.pi * 0.6;

      final paint = Paint()
        ..color = FluxTheme.accent.withValues(alpha: 1.0 - (i * 0.25))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round;

      final radius = baseRadius + (i * 15) * pulseValue;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }

    // Draw outer pulse ring
    final outerPaint = Paint()
      ..color = FluxTheme.accent.withValues(alpha: 0.3 * pulseValue)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(center, baseRadius + 40 * pulseValue, outerPaint);
  }

  @override
  bool shouldRepaint(covariant _VoiceRingPainter oldDelegate) {
    return oldDelegate.pulseValue != pulseValue ||
        oldDelegate.rotationValue != rotationValue ||
        oldDelegate.isActive != isActive;
  }
}