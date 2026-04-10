import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../config/theme.dart';
import '../models/models.dart';

class PolicyCard extends StatefulWidget {
  final Policy policy;
  final int index;

  const PolicyCard({
    required this.policy,
    required this.index,
  });

  @override
  State<PolicyCard> createState() => _PolicyCardState();
}

class _PolicyCardState extends State<PolicyCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  String _getPolicyIcon() {
    switch (widget.policy.type.toLowerCase()) {
      case 'auto':
        return '🚗';
      case 'health':
        return '🏥';
      case 'travel':
        return '✈️';
      case 'home':
        return '🏠';
      default:
        return '📋';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _scaleController.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _scaleController.reverse();
      },
      child: GestureDetector(
        onTap: () => context.pushNamed('policy-detail', pathParameters: {'id': widget.policy.id}),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border(
                left: BorderSide(
                  color: AppColors.primary,
                  width: 4,
                ),
                top: BorderSide(
                  color: AppColors.cardBorder,
                  width: 1,
                ),
                right: BorderSide(
                  color: AppColors.cardBorder,
                  width: 1,
                ),
                bottom: BorderSide(
                  color: AppColors.cardBorder,
                  width: 1,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.cardBorder,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row 1: Icon + Status Badge
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.pageBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          _getPolicyIcon(),
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                    _buildStatusBadge(),
                  ],
                ),
                const SizedBox(height: 12),
                // Row 2: Policy Type Name
                Text(
                  widget.policy.type,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 4),
                // Row 3: Policy Number
                Text(
                  widget.policy.policyNumber,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.accentLight,
                  ),
                ),
                const SizedBox(height: 16),
                // Row 4: Coverage Label + Percentage + Progress Bar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Coverage',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${widget.policy.coveragePercentage.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.heroDeep,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: widget.policy.coveragePercentage / 100,
                        minHeight: 8,
                        backgroundColor: AppColors.cardBorder,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _buildProgressGradient(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Row 5: Premium + Expiry
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Premium',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.accentLight,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${widget.policy.premiumAmount.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkText,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Expires',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.accentLight,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${widget.policy.endDate.month}/${widget.policy.endDate.day}/${widget.policy.endDate.year}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accentLight,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Row 6: Raise Claim Button
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      context.pushNamed(
                        'claim-form',
                        pathParameters: {'policyId': widget.policy.id},
                      );
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Raise Claim'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.sidebar,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    final isActive = widget.policy.status.toLowerCase() == 'active';
    final isExpired = widget.policy.status.toLowerCase() == 'expired';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isExpired ? AppColors.error : AppColors.pageBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isExpired ? AppColors.errorText : AppColors.primary,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            _PulsingDot()
          else
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: isExpired ? AppColors.errorText : AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
          const SizedBox(width: 6),
          Text(
            widget.policy.status,
            style: TextStyle(
              color: isExpired ? AppColors.errorText : AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Color _buildProgressGradient() {
    // LinearProgressIndicator doesn't support gradients directly,
    // so we use the midpoint color between the two gradient colors
    return AppColors.heroDeep;
  }
}

class _PulsingDot extends StatefulWidget {
  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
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
    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
