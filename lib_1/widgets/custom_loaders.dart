import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../config/theme.dart';

class PremiumLoader extends StatefulWidget {
  final double size;
  final String? message;

  const PremiumLoader({
    super.key,
    this.size = 100,
    this.message,
  });

  @override
  State<PremiumLoader> createState() => _PremiumLoaderState();
}

class _PremiumLoaderState extends State<PremiumLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: widget.size,
          height: widget.size,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _LoaderPainter(
                  progress: _controller.value,
                  baseColor: AppColors.primary,
                  accentColor: AppColors.secondary,
                ),
              );
            },
          ),
        ),
        if (widget.message != null) ...[
          const SizedBox(height: AppSpacing.xl),
          Text(
            widget.message!,
            style: AppTextStyles.bodyMedium(context).copyWith(
              color: AppColors.textPrimary,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ],
    );
  }
}

class _LoaderPainter extends CustomPainter {
  final double progress;
  final Color baseColor;
  final Color accentColor;

  _LoaderPainter({
    required this.progress,
    required this.baseColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.4;

    // Background ring
    final bgPaint = Paint()
      ..color = baseColor.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius, bgPaint);

    // Orbiting blobs
    for (int i = 0; i < 3; i++) {
      final offsetMultiplier = (i * 2 * math.pi / 3);
      final currentProgress = (progress * 2 * math.pi + offsetMultiplier) % (2 * math.pi);
      
      final x = center.dx + radius * math.cos(currentProgress);
      final y = center.dy + radius * math.sin(currentProgress);
      
      final blobPaint = Paint()
        ..color = Color.lerp(baseColor, accentColor, i / 2)!
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      
      canvas.drawCircle(Offset(x, y), 12 + (math.sin(progress * 10 + i) * 4), blobPaint);
      
      final corePaint = Paint()..color = Colors.white.withOpacity(0.8);
      canvas.drawCircle(Offset(x, y), 4, corePaint);
    }

    // Inner morphing shape
    final path = Path();
    final innerRadius = radius * 0.6;
    for (int i = 0; i < 8; i++) {
      final angle = i * 2 * math.pi / 8;
      final variance = math.sin(progress * 8 + i) * 10;
      final r = innerRadius + variance;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    final innerPaint = Paint()
      ..shader = LinearGradient(
        colors: [baseColor.withOpacity(0.2), accentColor.withOpacity(0.2)],
      ).createShader(Rect.fromCircle(center: center, radius: innerRadius))
      ..style = PaintingStyle.fill;
    
    canvas.drawPath(path, innerPaint);
  }

  @override
  bool shouldRepaint(covariant _LoaderPainter oldDelegate) => true;
}
