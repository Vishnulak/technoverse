import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../../widgets/custom_loaders.dart';

class ClaimFormScreen extends ConsumerStatefulWidget {
  final String policyId;
  const ClaimFormScreen({super.key, required this.policyId});

  @override
  ConsumerState<ClaimFormScreen> createState() => _ClaimFormScreenState();
}

class _ClaimFormScreenState extends ConsumerState<ClaimFormScreen> {
  final _descriptionController = TextEditingController();
  String _paymentMethod = 'UPI';

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final policyAsync = ref.watch(policyDetailProvider(widget.policyId));

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Raise Claim', style: AppTextStyles.heading2(context)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: policyAsync.when(
        data: (policy) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PolicySummaryCard(policy: policy),
              const SizedBox(height: AppSpacing.xxl),
              Text('What happened?', style: AppTextStyles.heading2(context)),
              const SizedBox(height: AppSpacing.md),
              _CustomTextField(
                controller: _descriptionController,
                hint: 'Describe the incident in detail...',
                maxLines: 4,
              ),
              const SizedBox(height: AppSpacing.xl),
              _FileUploadSection(),
              const SizedBox(height: AppSpacing.xl),
              Text('Payout Method', style: AppTextStyles.heading2(context)),
              const SizedBox(height: AppSpacing.md),
              _PaymentToggle(
                value: _paymentMethod,
                onChanged: (val) => setState(() => _paymentMethod = val),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              ElevatedButton(
                onPressed: () {
                  ref.read(processingProvider.notifier).reset();
                  context.push('/claim/processing');
                  ref.read(processingProvider.notifier).startWorkflow();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                child: const Text('Submit Claim Application', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: PremiumLoader()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _PolicySummaryCard extends StatelessWidget {
  final dynamic policy;
  const _PolicySummaryCard({required this.policy});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: const Icon(Icons.shield, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.lg),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(policy.type, style: AppTextStyles.bodyLarge(context)),
              Text(policy.policyNumber, style: AppTextStyles.bodyMedium(context)),
            ],
          ),
        ],
      ),
    );
  }
}

class _CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLines;

  const _CustomTextField({required this.controller, required this.hint, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textTertiary),
        fillColor: AppColors.surface,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}

class _FileUploadSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Supporting Files', style: AppTextStyles.heading2(context)),
        const SizedBox(height: AppSpacing.md),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 40),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.input),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Column(
            children: [
              const Icon(Icons.cloud_upload_outlined, size: 48, color: AppColors.primary),
              const SizedBox(height: AppSpacing.md),
              Text('Upload PDF or Images', style: AppTextStyles.bodyMedium(context)),
            ],
          ),
        ),
      ],
    );
  }
}

class _PaymentToggle extends StatelessWidget {
  final String value;
  final Function(String) onChanged;

  const _PaymentToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ToggleItem(label: 'UPI', isSelected: value == 'UPI', onTap: () => onChanged('UPI')),
        const SizedBox(width: AppSpacing.md),
        _ToggleItem(label: 'Bank', isSelected: value == 'Bank', onTap: () => onChanged('Bank')),
      ],
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleItem({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.button),
            border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textSecondary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

