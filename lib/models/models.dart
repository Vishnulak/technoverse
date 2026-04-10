import 'package:uuid/uuid.dart';

// Policy Model
class Policy {
  final String id;
  final String policyNumber;
  final String type; // Auto, Health, Travel, Home
  final String holderName;
  final DateTime startDate;
  final DateTime endDate;
  final double premiumAmount;
  final double coverageAmount;
  final String status; // Active, Expired, Pending
  final double coveragePercentage;
  final List<String> coverageItems;

  Policy({
    String? id,
    required this.policyNumber,
    required this.type,
    required this.holderName,
    required this.startDate,
    required this.endDate,
    required this.premiumAmount,
    required this.coverageAmount,
    required this.status,
    required this.coveragePercentage,
    required this.coverageItems,
  }) : id = id ?? const Uuid().v4();

  factory Policy.mock() {
    return Policy(
      policyNumber: 'POL-2024-001',
      type: 'Auto',
      holderName: 'John Doe',
      startDate: DateTime(2024, 1, 1),
      endDate: DateTime(2025, 1, 1),
      premiumAmount: 1200,
      coverageAmount: 100000,
      status: 'Active',
      coveragePercentage: 85,
      coverageItems: ['Collision', 'Comprehensive', 'Liability'],
    );
  }
}

// Claim Model
class Claim {
  final String id;
  final String policyId;
  final String claimNumber;
  final String type; // Accident, Theft, Damage, Medical
  final String status; // Initiated, Processing, Approved, Rejected, Paid
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String description;
  final double claimAmount;
  final double? approvedAmount;
  final String? rejectionReason;
  final List<String> attachmentUrls;
  final String processingStep; // OCR, Validation, FraudCheck, Decision

  Claim({
    String? id,
    required this.policyId,
    required this.claimNumber,
    required this.type,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    required this.description,
    required this.claimAmount,
    this.approvedAmount,
    this.rejectionReason,
    required this.attachmentUrls,
    required this.processingStep,
  }) : id = id ?? const Uuid().v4();

  factory Claim.mock() {
    return Claim(
      policyId: 'policy-1',
      claimNumber: 'CLM-2024-001',
      type: 'Accident',
      status: 'Processing',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      description: 'Minor collision on highway',
      claimAmount: 5000,
      attachmentUrls: [],
      processingStep: 'Validation',
    );
  }
}

// User Model
class User {
  final String id;
  final String email;
  final String fullName;
  final String? phoneNumber;
  final String? avatarUrl;
  final DateTime createdAt;

  User({
    String? id,
    required this.email,
    required this.fullName,
    this.phoneNumber,
    this.avatarUrl,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  factory User.mock() {
    return User(
      email: 'john@example.com',
      fullName: 'John Doe',
      phoneNumber: '+1 (555) 123-4567',
    );
  }
}

// Auth State
class AuthState {
  final bool isAuthenticated;
  final User? user;
  final String? error;
  final bool isLoading;

  const AuthState({
    this.isAuthenticated = false,
    this.user,
    this.error,
    this.isLoading = false,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    User? user,
    String? error,
    bool? isLoading,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: error,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
