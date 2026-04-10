import 'package:flutter/material.dart';
import '../config/theme.dart';

class ShimmerLoader extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final bool isCircle;

  const ShimmerLoader({
    this.width = double.infinity,
    this.height = 100,
    this.borderRadius = AppRadius.card,
    this.isCircle = false,
  });

  @override
  State<ShimmerLoader> createState() => _ShimmerLoaderState();
}

class _ShimmerLoaderState extends State<ShimmerLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();

    _animation = Tween<double>(begin: -1, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            shape: widget.isCircle ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: widget.isCircle ? null : BorderRadius.circular(widget.borderRadius),
            color: AppColors.secondarySurface,
          ),
          child: ShaderMask(
            shaderCallback: (bounds) {
              return LinearGradient(
                begin: Alignment(-1 - _animation.value, 0),
                end: Alignment(1 - _animation.value, 0),
                colors: [
                  AppColors.secondarySurface,
                  AppColors.cardSurfaceLight,
                  AppColors.secondarySurface,
                ],
                stops: const [0.0, 0.5, 1.0],
              ).createShader(bounds);
            },
            child: Container(
              color: AppColors.secondarySurface,
            ),
          ),
        );
      },
    );
  }
}

class ShimmerCardLoader extends StatelessWidget {
  final int itemCount;
  final double height;

  const ShimmerCardLoader({
    this.itemCount = 3,
    this.height = 120,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: ShimmerLoader(height: height),
        );
      },
    );
  }
}
