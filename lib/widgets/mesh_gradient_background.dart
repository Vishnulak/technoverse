import 'package:flutter/material.dart';
import '../config/theme.dart';

class MeshGradientBackground extends StatefulWidget {
  final Widget child;
  final List<Color>? colors;

  const MeshGradientBackground({
    required this.child,
    this.colors,
  });

  @override
  State<MeshGradientBackground> createState() =>
      _MeshGradientBackgroundState();
}

class _MeshGradientBackgroundState extends State<MeshGradientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.colors ??
        [
          AppColors.primaryBackground,
          AppColors.cardSurfaceLight.withOpacity(0.3),
          AppColors.blue50.withOpacity(0.2),
          AppColors.primaryCTA.withOpacity(0.05),
        ];

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(
                0.5 + (0.3 * ((_controller.value * 2 - 1).abs() - 0.5)),
                0.5 + (0.3 * ((_controller.value * 3 - 1).abs() - 0.5)),
              ),
              radius: 1.5,
              colors: colors,
              stops: const [0.0, 0.3, 0.6, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Secondary gradient layer
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(
                      -1 + (_controller.value * 2),
                      -1 + (_controller.value * 1.5),
                    ),
                    end: Alignment(
                      1 - (_controller.value * 2),
                      1 - (_controller.value * 1.5),
                    ),
                    colors: [
                      Colors.transparent,
                      AppColors.primaryCTA.withOpacity(0.03),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              child!,
            ],
          ),
        );
      },
      child: widget.child,
    );
  }
}
