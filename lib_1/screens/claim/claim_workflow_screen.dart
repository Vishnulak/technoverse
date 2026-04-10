import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../../widgets/primary_button.dart';

class ClaimWorkflowScreen extends ConsumerStatefulWidget {
  final String policyId;

  const ClaimWorkflowScreen({required this.policyId});

  @override
  ConsumerState<ClaimWorkflowScreen> createState() =>
      _ClaimWorkflowScreenState();
}

class _ClaimWorkflowScreenState extends ConsumerState<ClaimWorkflowScreen>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'File a Claim',
          style: AppTextStyles.heading2(context),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          _WorkflowProgressBar(
            currentStep: _currentStep,
            totalSteps: 3,
          ),
          // Content
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => _currentStep = index);
              },
              children: [
                _IncidentDetailsStep(policyId: widget.policyId),
                _DocumentUploadStep(),
                _PaymentMethodStep(),
              ],
            ),
          ),
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: const Text('Back'),
                    ),
                  ),
                if (_currentStep > 0) const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: PrimaryButton(
                    label: _currentStep == 2 ? 'Submit Claim' : 'Next',
                    onPressed: () {
                      if (_currentStep == 2) {
                        // Submit claim and navigate to processing
                        context.go('/claim/processing/claim-123');
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkflowProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const _WorkflowProgressBar({
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    final steps = ['Incident Details', 'Documents', 'Payment Method'];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        border: Border(
          bottom: BorderSide(color: AppColors.borderLight),
        ),
      ),
      child: Column(
        children: [
          // Step indicators
          Row(
            children: List.generate(
              totalSteps,
              (index) => Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: index <= currentStep
                                  ? AppColors.primaryCTA
                                  : AppColors.borderLight,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        if (index < totalSteps - 1)
                          const SizedBox(width: AppSpacing.sm),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: index <= currentStep
                            ? AppColors.primaryCTA
                            : AppColors.cardSurfaceLight,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: index <= currentStep
                              ? AppColors.primaryCTA
                              : AppColors.borderLight,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: index < currentStep
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 20,
                              )
                            : Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: index <= currentStep
                                      ? Colors.white
                                      : AppColors.textSecondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          // Step labels
          Row(
            children: List.generate(
              totalSteps,
              (index) => Expanded(
                child: Text(
                  steps[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: index <= currentStep
                        ? AppColors.primaryCTA
                        : AppColors.textSecondary,
                    fontWeight: index == currentStep
                        ? FontWeight.w600
                        : FontWeight.w400,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IncidentDetailsStep extends StatefulWidget {
  final String policyId;

  const _IncidentDetailsStep({required this.policyId});

  @override
  State<_IncidentDetailsStep> createState() => _IncidentDetailsStepState();
}

class _IncidentDetailsStepState extends State<_IncidentDetailsStep> {
  final _descriptionController = TextEditingController();
  String _selectedType = 'Accident';

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Incident Details',
            style: AppTextStyles.heading2(context),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Provide minimal information about your claim',
            style: AppTextStyles.bodyMedium(context),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Auto-filled fields
          _InfoCard(
            label: 'Policy ID',
            value: widget.policyId,
          ),
          const SizedBox(height: AppSpacing.lg),
          _InfoCard(
            label: 'Policy Type',
            value: 'Auto Insurance',
          ),
          const SizedBox(height: AppSpacing.lg),
          // Claim type selector
          Text(
            'Claim Type',
            style: AppTextStyles.label(context),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: ['Accident', 'Theft', 'Damage', 'Medical']
                .map(
                  (type) => FilterChip(
                    label: Text(type),
                    selected: _selectedType == type,
                    onSelected: (selected) {
                      setState(() => _selectedType = type);
                    },
                    backgroundColor: AppColors.cardSurfaceLight,
                    selectedColor: AppColors.primaryCTA.withOpacity(0.2),
                    side: BorderSide(
                      color: _selectedType == type
                          ? AppColors.primaryCTA
                          : AppColors.borderLight,
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Description
          Text(
            'Incident Description',
            style: AppTextStyles.label(context),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _descriptionController,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: 'Describe what happened...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.input),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.input),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.input),
                borderSide:
                    const BorderSide(color: AppColors.primaryCTA, width: 2),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          // Character counter
          Text(
            '${_descriptionController.text.length}/500',
            style: AppTextStyles.bodySmall(context),
          ),
        ],
      ),
    );
  }
}

class _DocumentUploadStep extends StatefulWidget {
  @override
  State<_DocumentUploadStep> createState() => _DocumentUploadStepState();
}

class _DocumentUploadStepState extends State<_DocumentUploadStep> {
  List<String> _uploadedFiles = [];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Upload Supporting Documents',
            style: AppTextStyles.heading2(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Upload images or PDFs to support your claim',
            style: AppTextStyles.bodyMedium(context),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Upload zone
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.primaryCTA,
                width: 2,
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(AppRadius.card),
              color: AppColors.cardSurfaceLight.withOpacity(0.5),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  size: 48,
                  color: AppColors.primaryCTA,
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Drag and drop files here',
                  style: AppTextStyles.heading3(context),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'or click to browse',
                  style: AppTextStyles.bodyMedium(context),
                ),
                const SizedBox(height: AppSpacing.lg),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _uploadedFiles.add('document_${_uploadedFiles.length + 1}.pdf');
                    });
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Select Files'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Uploaded files list
          if (_uploadedFiles.isNotEmpty) ...[
            Text(
              'Uploaded Files (${_uploadedFiles.length})',
              style: AppTextStyles.label(context),
            ),
            const SizedBox(height: AppSpacing.md),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _uploadedFiles.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.cardSurfaceLight,
                    borderRadius: BorderRadius.circular(AppRadius.button),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.description,
                        color: AppColors.primaryCTA,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(_uploadedFiles[index]),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          setState(() {
                            _uploadedFiles.removeAt(index);
                          });
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _PaymentMethodStep extends StatefulWidget {
  @override
  State<_PaymentMethodStep> createState() => _PaymentMethodStepState();
}

class _PaymentMethodStepState extends State<_PaymentMethodStep> {
  String _selectedMethod = 'bank';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Method',
            style: AppTextStyles.heading2(context),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'How would you like to receive your payout?',
            style: AppTextStyles.bodyMedium(context),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Bank transfer option
          _PaymentOption(
            title: 'Bank Transfer',
            subtitle: 'Direct deposit to your account',
            icon: Icons.account_balance,
            isSelected: _selectedMethod == 'bank',
            onTap: () => setState(() => _selectedMethod = 'bank'),
          ),
          const SizedBox(height: AppSpacing.lg),
          // UPI option
          _PaymentOption(
            title: 'UPI',
            subtitle: 'Instant transfer via UPI',
            icon: Icons.mobile_friendly,
            isSelected: _selectedMethod == 'upi',
            onTap: () => setState(() => _selectedMethod = 'upi'),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Bank details form (if bank selected)
          if (_selectedMethod == 'bank') ...[
            Text(
              'Bank Details',
              style: AppTextStyles.label(context),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              decoration: InputDecoration(
                labelText: 'Account Holder Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.input),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              decoration: InputDecoration(
                labelText: 'Account Number',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.input),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              decoration: InputDecoration(
                labelText: 'IFSC Code',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.input),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryCTA.withOpacity(0.1)
              : AppColors.cardSurfaceLight,
          border: Border.all(
            color: isSelected ? AppColors.primaryCTA : AppColors.borderLight,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryCTA
                    : AppColors.cardSurfaceLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.primaryCTA,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.label(context),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall(context),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: AppColors.primaryCTA,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;

  const _InfoCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.cardSurfaceLight,
        borderRadius: BorderRadius.circular(AppRadius.button),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.label(context),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium(context),
          ),
        ],
      ),
    );
  }
}
