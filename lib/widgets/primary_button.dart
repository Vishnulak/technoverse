import 'package:flutter/material.dart';
import '../config/theme.dart';

class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isSuccess;
  final bool isDisabled;
  final double? width;
  final double? height;
  final IconData? icon;

  const PrimaryButton({
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isSuccess = false,
    this.isDisabled = false,
    this.width,
    this.height,
    this.icon,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 80),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _scaleController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _scaleController.reverse();
  }

  void _onTapCancel() {
    _scaleController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.isDisabled || widget.isLoading ? null : _onTapDown,
      onTapUp: widget.isDisabled || widget.isLoading ? null : _onTapUp,
      onTapCancel: widget.isDisabled || widget.isLoading ? null : _onTapCancel,
      onTap: widget.isDisabled || widget.isLoading ? null : widget.onPressed,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedSwitcher(
          duration: AppDurations.normal,
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: _buildButtonContent(),
        ),
      ),
    );
  }

  Widget _buildButtonContent() {
    if (widget.isSuccess) {
      return Container(
        width: widget.width ?? 200,
        height: widget.height ?? 48,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.success, Color(0xFF059669)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppRadius.button),
          boxShadow: [
            BoxShadow(
              color: AppColors.success.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: Icon(Icons.check, color: Colors.white, size: 24),
        ),
      );
    }

    if (widget.isLoading) {
      return Container(
        width: widget.width ?? 200,
        height: widget.height ?? 48,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primaryCTA, AppColors.primaryCTADark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppRadius.button),
          boxShadow: AppShadows.blueGlow,
        ),
        child: const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        ),
      );
    }

    return Container(
      width: widget.width ?? 200,
      height: widget.height ?? 48,
      decoration: BoxDecoration(
        gradient: widget.isDisabled
            ? null
            : const LinearGradient(
                colors: [AppColors.primaryCTA, AppColors.primaryCTADark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        color: widget.isDisabled ? AppColors.blue100 : null,
        borderRadius: BorderRadius.circular(AppRadius.button),
        boxShadow: widget.isDisabled ? null : AppShadows.blueGlow,
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              Icon(
                widget.icon,
                color: widget.isDisabled ? AppColors.textTertiary : Colors.white,
                size: 18,
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            Text(
              widget.label,
              style: TextStyle(
                color: widget.isDisabled ? AppColors.textTertiary : Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
