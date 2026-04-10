import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../services/mock_service.dart';

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2)); // Simulate API call
    
    if (email.isNotEmpty && password.isNotEmpty) {
      state = state.copyWith(
        isAuthenticated: true,
        user: User.mock(),
        isLoading: false,
      );
    } else {
      state = state.copyWith(
        error: 'Invalid credentials',
        isLoading: false,
      );
    }
  }

  Future<void> logout() async {
    state = const AuthState();
  }

  Future<void> loginWithGoogle() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2));
    state = state.copyWith(
      isAuthenticated: true,
      user: User.mock(),
      isLoading: false,
    );
  }
}

// Policies Provider
final policiesProvider = FutureProvider<List<Policy>>((ref) async {
  await Future.delayed(const Duration(seconds: 1)); // Simulate API call
  return MockService.getMockPolicies();
});

final policyDetailProvider = FutureProvider.family<Policy, String>((ref, policyId) async {
  await Future.delayed(const Duration(milliseconds: 500));
  final policies = await ref.watch(policiesProvider.future);
  return policies.firstWhere((p) => p.id == policyId);
});

// Claims Provider
final claimsProvider = FutureProvider<List<Claim>>((ref) async {
  await Future.delayed(const Duration(seconds: 1));
  return MockService.getMockClaims();
});

final claimDetailProvider = FutureProvider.family<Claim, String>((ref, claimId) async {
  await Future.delayed(const Duration(milliseconds: 500));
  final claims = await ref.watch(claimsProvider.future);
  return claims.firstWhere((c) => c.id == claimId);
});

// Claim Form State
final claimFormProvider = StateNotifierProvider<ClaimFormNotifier, ClaimFormState>((ref) {
  return ClaimFormNotifier();
});

class ClaimFormState {
  final int currentStep;
  final String? policyId;
  final String description;
  final List<String> attachments;
  final String paymentMethod; // bank or upi
  final bool isSubmitting;

  ClaimFormState({
    this.currentStep = 0,
    this.policyId,
    this.description = '',
    this.attachments = const [],
    this.paymentMethod = 'bank',
    this.isSubmitting = false,
  });

  ClaimFormState copyWith({
    int? currentStep,
    String? policyId,
    String? description,
    List<String>? attachments,
    String? paymentMethod,
    bool? isSubmitting,
  }) {
    return ClaimFormState(
      currentStep: currentStep ?? this.currentStep,
      policyId: policyId ?? this.policyId,
      description: description ?? this.description,
      attachments: attachments ?? this.attachments,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

class ClaimFormNotifier extends StateNotifier<ClaimFormState> {
  ClaimFormNotifier() : super(ClaimFormState());

  void setStep(int step) {
    state = state.copyWith(currentStep: step);
  }

  void setDescription(String description) {
    state = state.copyWith(description: description);
  }

  void addAttachment(String url) {
    state = state.copyWith(
      attachments: [...state.attachments, url],
    );
  }

  void removeAttachment(String url) {
    state = state.copyWith(
      attachments: state.attachments.where((a) => a != url).toList(),
    );
  }

  void setPaymentMethod(String method) {
    state = state.copyWith(paymentMethod: method);
  }

  Future<void> submitClaim() async {
    state = state.copyWith(isSubmitting: true);
    await Future.delayed(const Duration(seconds: 2));
    state = state.copyWith(isSubmitting: false);
  }

  void reset() {
    state = ClaimFormState();
  }
}

// Processing State
final processingProvider = StateNotifierProvider<ProcessingNotifier, ProcessingState>((ref) {
  return ProcessingNotifier();
});

class ProcessingState {
  final List<ProcessingStep> steps;
  final int currentStepIndex;
  final bool isComplete;
  final String riskScore; // LOW, MEDIUM, HIGH
  final Map<String, dynamic> extractedData;
  final double payoutAmount;

  ProcessingState({
    required this.steps,
    this.currentStepIndex = 0,
    this.isComplete = false,
    this.riskScore = 'PENDING',
    this.extractedData = const {},
    this.payoutAmount = 0.0,
  });

  ProcessingState copyWith({
    List<ProcessingStep>? steps,
    int? currentStepIndex,
    bool? isComplete,
    String? riskScore,
    Map<String, dynamic>? extractedData,
    double? payoutAmount,
  }) {
    return ProcessingState(
      steps: steps ?? this.steps,
      currentStepIndex: currentStepIndex ?? this.currentStepIndex,
      isComplete: isComplete ?? this.isComplete,
      riskScore: riskScore ?? this.riskScore,
      extractedData: extractedData ?? this.extractedData,
      payoutAmount: payoutAmount ?? this.payoutAmount,
    );
  }
}

class ProcessingStep {
  final String name;
  final String status; // pending, processing, completed, error
  final String? message;

  ProcessingStep({
    required this.name,
    required this.status,
    this.message,
  });

  ProcessingStep copyWith({
    String? name,
    String? status,
    String? message,
  }) {
    return ProcessingStep(
      name: name ?? this.name,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}

class ProcessingNotifier extends StateNotifier<ProcessingState> {
  ProcessingNotifier()
      : super(ProcessingState(
          steps: [
            ProcessingStep(name: 'Claim Creation', status: 'completed', message: 'Status: INITIATED'),
            ProcessingStep(name: 'File Storage', status: 'pending'),
            ProcessingStep(name: 'OCR & Extraction', status: 'pending'),
            ProcessingStep(name: 'Data Structuring', status: 'pending'),
            ProcessingStep(name: 'Policy Validation', status: 'pending'),
            ProcessingStep(name: 'Claim Validation', status: 'pending'),
            ProcessingStep(name: 'Fraud Detection', status: 'pending'),
            ProcessingStep(name: 'Decision Engine', status: 'pending'),
            ProcessingStep(name: 'Payout Calculation', status: 'pending'),
            ProcessingStep(name: 'System Interaction', status: 'pending'),
            ProcessingStep(name: 'Payment Processing', status: 'pending'),
          ],
        ));

  Future<void> startWorkflow() async {
    final workflowSteps = [
      'uploading files...',
      'reading documents...',
      'structuring claim data...',
      'verifying policy coverage...',
      'checking document consistency...',
      'analyzing fraud patterns...',
      'determining approval...',
      'applying deductibles...',
      'notifying insurance carriers...',
      'triggering bank transfer...',
    ];

    for (int i = 1; i < state.steps.length; i++) {
       // Set step to processing
      _updateStep(i, 'processing', message: workflowSteps[i-1]);
      await Future.delayed(const Duration(seconds: 2));

      // Specific Logic for certain steps
      if (state.steps[i].name == 'OCR & Extraction') {
        state = state.copyWith(extractedData: {
          'Amount': '\$1,250.00',
          'Date': '2024-04-09',
          'Vendor': 'Metro Health Hospital',
        });
      }

      if (state.steps[i].name == 'Fraud Detection') {
        await Future.delayed(const Duration(seconds: 1));
        state = state.copyWith(riskScore: 'LOW');
      }

      if (state.steps[i].name == 'Payout Calculation') {
        state = state.copyWith(payoutAmount: 1100.0);
      }

      // Complete step
      _updateStep(i, 'completed');
    }

    state = state.copyWith(isComplete: true);
  }

  void _updateStep(int index, String status, {String? message}) {
    final updatedSteps = List<ProcessingStep>.from(state.steps);
    updatedSteps[index] = updatedSteps[index].copyWith(
      status: status,
      message: message,
    );
    state = state.copyWith(
      steps: updatedSteps,
      currentStepIndex: index,
    );
  }

  void reset() {
    state = ProcessingState(
      steps: [
        ProcessingStep(name: 'Claim Creation', status: 'completed', message: 'Status: INITIATED'),
        ProcessingStep(name: 'File Storage', status: 'pending'),
        ProcessingStep(name: 'OCR & Extraction', status: 'pending'),
        ProcessingStep(name: 'Data Structuring', status: 'pending'),
        ProcessingStep(name: 'Policy Validation', status: 'pending'),
        ProcessingStep(name: 'Claim Validation', status: 'pending'),
        ProcessingStep(name: 'Fraud Detection', status: 'pending'),
        ProcessingStep(name: 'Decision Engine', status: 'pending'),
        ProcessingStep(name: 'Payout Calculation', status: 'pending'),
        ProcessingStep(name: 'System Interaction', status: 'pending'),
        ProcessingStep(name: 'Payment Processing', status: 'pending'),
      ],
    );
  }
}

// Notification Provider
final notificationProvider = StateProvider<String?>((ref) => null);
