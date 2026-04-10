import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../../widgets/shimmer_loader.dart';

class ClaimHistoryScreen extends ConsumerWidget {
  const ClaimHistoryScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final claimsAsync = ref.watch(claimsProvider);
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isMobile ? AppSpacing.lg : AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Claim History',
                style: AppTextStyles.heading1(context),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Filter Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['All', 'Approved', 'Rejected', 'Processing'].map((status) {
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.md),
                      child: Chip(
                        label: Text(status),
                        backgroundColor: AppColors.secondarySurface,
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              // Claims List
              claimsAsync.when(
                data: (claims) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: claims.length,
                    itemBuilder: (context, index) {
                      final claim = claims[index];
                      return _buildClaimTile(context, claim);
                    },
                  );
                },
                loading: () => const ShimmerCardLoader(itemCount: 5),
                error: (error, stack) => Center(child: Text('Error: $error')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildClaimTile(BuildContext context, dynamic claim) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(claim.claimNumber, style: AppTextStyles.heading3(context)),
                    const SizedBox(height: AppSpacing.sm),
                    Text(claim.type, style: AppTextStyles.bodySmall(context)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(claim.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.chip),
                ),
                child: Text(
                  claim.status,
                  style: TextStyle(
                    color: _getStatusColor(claim.status),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Amount: \$${claim.claimAmount}',
                style: AppTextStyles.bodyMedium(context),
              ),
              Text(
                claim.createdAt.toString().split(' ')[0],
                style: AppTextStyles.bodySmall(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return AppColors.success;
      case 'rejected':
        return AppColors.error;
      case 'processing':
        return AppColors.warning;
      case 'paid':
        return AppColors.success;
      default:
        return AppColors.info;
    }
  }
}
