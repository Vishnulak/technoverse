import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../../widgets/primary_button.dart';

class PolicyDetailScreen extends ConsumerWidget {
  final String policyId;

  const PolicyDetailScreen({required this.policyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final policyAsync = ref.watch(policyDetailProvider(policyId));

    return Scaffold(
      body: policyAsync.when(
        data: (policy) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => context.pop(),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              policy.type,
                              style: AppTextStyles.heading2(context),
                            ),
                            Text(
                              policy.policyNumber,
                              style: AppTextStyles.bodySmall(context),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  // Policy Details
                  _buildDetailSection(
                    context,
                    title: 'Policy Information',
                    children: [
                      _buildDetailRow('Holder', policy.holderName, context),
                      _buildDetailRow('Premium', '\$${policy.premiumAmount}', context),
                      _buildDetailRow('Coverage', '\$${policy.coverageAmount}', context),
                      _buildDetailRow('Status', policy.status, context),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  // Coverage Items
                  _buildDetailSection(
                    context,
                    title: 'Coverage Items',
                    children: policy.coverageItems
                        .map((item) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                              child: Row(
                                children: [
                                  const Icon(Icons.check_circle, color: AppColors.success, size: 20),
                                  const SizedBox(width: AppSpacing.md),
                                  Text(item, style: AppTextStyles.bodyMedium(context)),
                                ],
                              ),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  // Action Button
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      label: 'Raise Claim',
                      onPressed: () => context.pushNamed(
                        'claim-form',
                        pathParameters: {'policyId': policyId},
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }

  Widget _buildDetailSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.heading3(context)),
        const SizedBox(height: AppSpacing.lg),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.secondarySurface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodyMedium(context)),
          Text(value, style: AppTextStyles.bodyMedium(context)),
        ],
      ),
    );
  }
}
