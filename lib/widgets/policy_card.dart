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

class _PolicyCardState extends State<PolicyCard> {
  bool _isHovered = false;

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

  Color _getStatusColor() {
    switch (widget.policy.status.toLowerCase()) {
      case 'active':
        return AppColors.success;
      case 'expired':
        return AppColors.error;
      case 'pending':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => context.pushNamed('policy-detail', pathParameters: {'id': widget.policy.id}),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryBackground,
                AppColors.blue50.withOpacity(0.5),
              ],
            ),
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: _isHovered ? AppColors.primaryCTA : AppColors.borderMedium,
              width: _isHovered ? 2 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.blue500.withOpacity(
                  _isHovered ? 0.15 : 0.08,
                ),
                blurRadius: _isHovered ? 16 : 12,
                offset: Offset(0, _isHovered ? 6 : 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with icon and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.blue100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        _getPolicyIcon(),
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppRadius.chip),
                      border: Border.all(
                        color: _getStatusColor().withOpacity(0.4),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      widget.policy.status,
                      style: TextStyle(
                        color: _getStatusColor(),
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              // Policy Type & Number
              Text(
                widget.policy.type,
                style: AppTextStyles.heading3(context).copyWith(
                  color: AppColors.blue900,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                widget.policy.policyNumber,
                style: AppTextStyles.bodySmall(context).copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Coverage Progress
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Coverage',
                        style: AppTextStyles.label(context).copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '${widget.policy.coveragePercentage.toStringAsFixed(0)}%',
                        style: AppTextStyles.label(context).copyWith(
                          color: AppColors.primaryCTA,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: widget.policy.coveragePercentage / 100,
                      minHeight: 8,
                      backgroundColor: AppColors.blue100,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.primaryCTA,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              // Footer with premium and expiry
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Premium',
                        style: AppTextStyles.bodySmall(context).copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '\$${widget.policy.premiumAmount.toStringAsFixed(0)}',
                        style: AppTextStyles.heading3(context).copyWith(
                          color: AppColors.blue900,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Expires',
                        style: AppTextStyles.bodySmall(context).copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${widget.policy.endDate.month}/${widget.policy.endDate.day}/${widget.policy.endDate.year}',
                        style: AppTextStyles.bodyMedium(context).copyWith(
                          color: AppColors.blue700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              // Raise Claim Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.pushNamed(
                      'claim-form',
                      pathParameters: {'policyId': widget.policy.id},
                    );
                  },
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text('Raise Claim'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryCTA,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.md,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.button),
                    ),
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
