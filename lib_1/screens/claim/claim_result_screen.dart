import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../../widgets/primary_button.dart';

class ClaimResultScreen extends ConsumerWidget {
  final String claimId;

  const ClaimResultScreen({required this.claimId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Simulate different outcomes
    final isApproved = claimId.hashCode % 3 == 0;
    final isRejected = claimId.hashCode % 3 == 1;
    final isUnderReview = claimId.hashCode % 3 == 2;

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Result icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: isApproved
                        ? AppColors.success.withOpacity(0.1)
                        : isRejected
                            ? AppColors.error.withOpacity(0.1)
                            : AppColors.warning.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isApproved
                          ? AppColors.success
                          : isRejected
                              ? AppColors.error
                              : AppColors.warning,
                      width: 3,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      isApproved
                          ? Icons.check_circle
                          : isRejected
                              ? Icons.cancel
                              : Icons.schedule,
                      size: 60,
                      color: isApproved
                          ? AppColors.success
                          : isRejected
                              ? AppColors.error
                              : AppColors.warning,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                // Title
                Text(
                  isApproved
                      ? 'Claim Approved!'
                      : isRejected
                          ? 'Claim Rejected'
                          : 'Under Review',
                  style: AppTextStyles.heading1(context).copyWith(
                    color: isApproved
                        ? AppColors.success
                        : isRejected
                            ? AppColors.error
                            : AppColors.warning,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Subtitle
                Text(
                  isApproved
                      ? 'Your claim has been approved and will be processed'
                      : isRejected
                          ? 'Your claim could not be approved at this time'
                          : 'Your claim is being reviewed by our team',
                  style: AppTextStyles.bodyMedium(context),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxl),
                // Details card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    color: AppColors.cardSurfaceLight,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Claim Details',
                        style: AppTextStyles.label(context),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _DetailRow(
                        label: 'Claim Number',
                        value: claimId,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _DetailRow(
                        label: 'Claim Amount',
                        value: '\$5,000.00',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (isApproved) ...[
                        _DetailRow(
                          label: 'Approved Amount',
                          value: '\$4,500.00',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _DetailRow(
                          label: 'Processing Fee',
                          value: '\$0.00',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _DetailRow(
                          label: 'Payout Amount',
                          value: '\$4,500.00',
                          isHighlight: true,
                        ),
                      ],
                      if (isRejected) ...[
                        _DetailRow(
                          label: 'Rejection Reason',
                          value: 'Claim outside coverage period',
                        ),
                      ],
                      if (isUnderReview) ...[
                        _DetailRow(
                          label: 'Status',
                          value: 'Pending Manual Review',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _DetailRow(
                          label: 'Expected Decision',
                          value: '3-5 business days',
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                // Status timeline
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.secondarySurface,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Claim Status Flow',
                        style: AppTextStyles.label(context),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _StatusBadge('Initiated', true),
                          _StatusBadge('Processing', true),
                          _StatusBadge('Validated', true),
                          _StatusBadge('Fraud Check', true),
                          _StatusBadge('Decision', true),
                          _StatusBadge(
                            isApproved
                                ? 'Approved'
                                : isRejected
                                    ? 'Rejected'
                                    : 'Review',
                            true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                // Action buttons
                if (isApproved) ...[
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      label: 'View Payout Details',
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
                if (isRejected) ...[
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('Appeal Decision'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    label: 'Back to Home',
                    onPressed: () => context.go('/home'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlight;

  const _DetailRow({
    required this.label,
    required this.value,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall(context),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium(context).copyWith(
            fontWeight: isHighlight ? FontWeight.w700 : FontWeight.w400,
            color: isHighlight ? AppColors.primaryCTA : null,
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final bool isCompleted;

  const _StatusBadge(this.label, this.isCompleted);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isCompleted
            ? AppColors.primaryCTA.withOpacity(0.2)
            : AppColors.borderLight,
        borderRadius: BorderRadius.circular(AppRadius.chip),
        border: Border.all(
          color: isCompleted ? AppColors.primaryCTA : AppColors.borderLight,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isCompleted ? AppColors.primaryCTA : AppColors.textSecondary,
          fontWeight: FontWeight.w600,
          fontSize: 10,
        ),
      ),
    );
  }
}
