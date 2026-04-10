import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';

class ClaimProcessingScreen extends ConsumerStatefulWidget {
  final String claimId;

  const ClaimProcessingScreen({required this.claimId});

  @override
  ConsumerState<ClaimProcessingScreen> createState() =>
      _ClaimProcessingScreenState();
}

class _ClaimProcessingScreenState extends ConsumerState<ClaimProcessingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _currentStepIndex = 0;

  final List<ProcessingStepData> _steps = [
    ProcessingStepData(
      title: 'Initiated',
      description: 'Claim record created',
      icon: Icons.check_circle,
    ),
    ProcessingStepData(
      title: 'Processing',
      description: 'Files uploaded & OCR extraction',
      icon: Icons.hourglass_bottom,
    ),
    ProcessingStepData(
      title: 'Validated',
      description: 'Policy & claim validation',
      icon: Icons.hourglass_bottom,
    ),
    ProcessingStepData(
      title: 'Fraud Check',
      description: 'Fraud detection analysis',
      icon: Icons.hourglass_bottom,
    ),
    ProcessingStepData(
      title: 'Decision',
      description: 'Final decision made',
      icon: Icons.hourglass_bottom,
    ),
    ProcessingStepData(
      title: 'Approved',
      description: 'Claim approved',
      icon: Icons.hourglass_bottom,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _startProcessing();
  }

  void _startProcessing() async {
    await Future.delayed(const Duration(seconds: 2));
    for (int i = 1; i < _steps.length; i++) {
      if (mounted) {
        setState(() => _currentStepIndex = i);
        _animationController.forward(from: 0);
        await Future.delayed(const Duration(seconds: 2));
      }
    }
    // Navigate to result after all steps complete
    if (mounted) {
      await Future.delayed(const Duration(seconds: 1));
      context.go('/claim/result/${widget.claimId}');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Processing Your Claim',
                  style: AppTextStyles.heading1(context),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Please wait while we process your claim',
                  style: AppTextStyles.bodyMedium(context),
                ),
                const SizedBox(height: AppSpacing.xxl),
                // Timeline
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    color: AppColors.cardSurfaceLight,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Column(
                    children: List.generate(
                      _steps.length,
                      (index) => _ProcessingStepWidget(
                        step: _steps[index],
                        isCompleted: index < _currentStepIndex,
                        isActive: index == _currentStepIndex,
                        isLast: index == _steps.length - 1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                // Current status
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.primaryCTA.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: AppColors.primaryCTA),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Current Status',
                        style: AppTextStyles.label(context),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        _steps[_currentStepIndex].title,
                        style: AppTextStyles.heading2(context).copyWith(
                          color: AppColors.primaryCTA,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        _steps[_currentStepIndex].description,
                        style: AppTextStyles.bodyMedium(context),
                      ),
                    ],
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

class ProcessingStepData {
  final String title;
  final String description;
  final IconData icon;

  ProcessingStepData({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class _ProcessingStepWidget extends StatelessWidget {
  final ProcessingStepData step;
  final bool isCompleted;
  final bool isActive;
  final bool isLast;

  const _ProcessingStepWidget({
    required this.step,
    required this.isCompleted,
    required this.isActive,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            // Step indicator
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isCompleted || isActive
                    ? AppColors.primaryCTA
                    : AppColors.secondarySurface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isActive ? AppColors.primaryCTA : AppColors.borderLight,
                  width: isActive ? 3 : 1,
                ),
              ),
              child: Center(
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 24,
                      )
                    : isActive
                        ? SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isActive
                                    ? Colors.white
                                    : AppColors.textSecondary,
                              ),
                            ),
                          )
                        : Text(
                            '',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            // Step details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: TextStyle(
                      color: isCompleted || isActive
                          ? AppColors.deepHeading
                          : AppColors.textSecondary,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    step.description,
                    style: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!isLast) ...[
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.only(left: 24),
            child: Container(
              width: 2,
              height: 24,
              color: isCompleted ? AppColors.primaryCTA : AppColors.borderLight,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}
