import 'package:flutter/material.dart';
import '../config/theme.dart';

class RippleButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isSuccess;
  final IconData? icon;
  final double width;
  final double height;

  const RippleButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isSuccess = false,
    this.icon,
    this.width = double.infinity,
    this.height = 56,
  });

  @override
  State<RippleButton> createState() => _RippleButtonState();
}

class _RippleButtonState extends State<RippleButton>
    with TickerProviderStateMixin {
  late AnimationController _rippleController;
  late AnimationController _scaleController;
  late Animation<double> _rippleAnimation;
  late Animation<double> _scaleAnimation;
  late List<_RippleData> _ripples;

  @override
  void initState() {
    super.initState();
    _ripples = [];

    _rippleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _rippleAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _rippleController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _addRipple(TapDownDetails details) {
    _ripples.add(
      _RippleData(
        position: details.localPosition,
        startTime: DateTime.now(),
      ),
    );

    _rippleController.forward(from: 0);
    _scaleController.forward();

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _scaleController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.isLoading || widget.isSuccess ? null : _addRipple,
      onTap: widget.isLoading || widget.isSuccess ? null : widget.onPressed,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.sidebar,
                AppColors.heroDeep,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppRadius.button),
            boxShadow: [
              BoxShadow(
                color: AppColors.sidebar.withOpacity(0.3),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Ripple effects (non-interactive)
              IgnorePointer(
                child: Stack(
                  children: [
                    ..._ripples.map((ripple) {
                      final elapsed = DateTime.now().difference(ripple.startTime);
                      final progress = (elapsed.inMilliseconds / 600).clamp(0.0, 1.0);

                      return Positioned(
                        left: ripple.position.dx,
                        top: ripple.position.dy,
                        child: Transform.translate(
                          offset: Offset(-ripple.position.dx, -ripple.position.dy),
                          child: Container(
                            width: widget.width * 2,
                            height: widget.height * 2,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(
                                (1 - progress) * 0.3,
                              ),
                            ),
                            transform: Matrix4.identity()
                              ..translate(ripple.position.dx, ripple.position.dy)
                              ..scale(progress),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
              // Button content
              Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: widget.isSuccess
                      ? const Icon(
                          Icons.check_circle,
                          color: Colors.white,
                          size: 28,
                        )
                      : widget.isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (widget.icon != null) ...[
                                  Icon(
                                    widget.icon,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                ],
                                Text(
                                  widget.label,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RippleData {
  final Offset position;
  final DateTime startTime;

  _RippleData({
    required this.position,
    required this.startTime,
  });
}
