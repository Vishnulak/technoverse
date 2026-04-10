import '../models/models.dart';

class MockService {
  static List<Policy> getMockPolicies() {
    return [
      Policy(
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
      ),
      Policy(
        policyNumber: 'POL-2024-002',
        type: 'Health',
        holderName: 'John Doe',
        startDate: DateTime(2024, 3, 15),
        endDate: DateTime(2025, 3, 15),
        premiumAmount: 450,
        coverageAmount: 500000,
        status: 'Active',
        coveragePercentage: 95,
        coverageItems: ['Hospitalization', 'Outpatient', 'Dental'],
      ),
      Policy(
        policyNumber: 'POL-2024-003',
        type: 'Travel',
        holderName: 'John Doe',
        startDate: DateTime(2024, 6, 1),
        endDate: DateTime(2024, 12, 31),
        premiumAmount: 250,
        coverageAmount: 50000,
        status: 'Active',
        coveragePercentage: 100,
        coverageItems: ['Trip Cancellation', 'Medical Emergency', 'Baggage Loss'],
      ),
      Policy(
        policyNumber: 'POL-2023-001',
        type: 'Home',
        holderName: 'John Doe',
        startDate: DateTime(2023, 1, 1),
        endDate: DateTime(2024, 1, 1),
        premiumAmount: 800,
        coverageAmount: 250000,
        status: 'Expired',
        coveragePercentage: 0,
        coverageItems: ['Fire', 'Theft', 'Natural Disaster'],
      ),
    ];
  }

  static List<Claim> getMockClaims() {
    return [
      Claim(
        policyId: 'policy-1',
        claimNumber: 'CLM-2024-001',
        type: 'Accident',
        status: 'Approved',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
        description: 'Minor collision on highway',
        claimAmount: 5000,
        approvedAmount: 4500,
        attachmentUrls: ['receipt.pdf', 'photo1.jpg', 'photo2.jpg'],
        processingStep: 'Decision',
      ),
      Claim(
        policyId: 'policy-2',
        claimNumber: 'CLM-2024-002',
        type: 'Medical',
        status: 'Processing',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        description: 'Emergency room visit',
        claimAmount: 2500,
        attachmentUrls: ['hospital_bill.pdf', 'prescription.pdf'],
        processingStep: 'Validation',
      ),
      Claim(
        policyId: 'policy-3',
        claimNumber: 'CLM-2024-003',
        type: 'Theft',
        status: 'Rejected',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now().subtract(const Duration(days: 8)),
        description: 'Laptop stolen from car',
        claimAmount: 1200,
        rejectionReason: 'Claim does not meet policy coverage criteria',
        attachmentUrls: ['police_report.pdf'],
        processingStep: 'Decision',
      ),
      Claim(
        policyId: 'policy-1',
        claimNumber: 'CLM-2024-004',
        type: 'Damage',
        status: 'Paid',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        updatedAt: DateTime.now().subtract(const Duration(days: 5)),
        description: 'Windshield damage',
        claimAmount: 800,
        approvedAmount: 800,
        attachmentUrls: ['damage_photo.jpg'],
        processingStep: 'Decision',
      ),
    ];
  }

  static Policy getPolicyById(String id) {
    final policies = getMockPolicies();
    return policies.firstWhere((p) => p.id == id);
  }

  static Claim getClaimById(String id) {
    final claims = getMockClaims();
    return claims.firstWhere((c) => c.id == id);
  }

  static Future<Claim> submitClaim({
    required String policyId,
    required String description,
    required double amount,
    required List<String> attachments,
  }) async {
    await Future.delayed(const Duration(seconds: 2));
    return Claim(
      policyId: policyId,
      claimNumber: 'CLM-${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}${DateTime.now().day.toString().padLeft(2, '0')}',
      type: 'Accident',
      status: 'Initiated',
      createdAt: DateTime.now(),
      description: description,
      claimAmount: amount,
      attachmentUrls: attachments,
      processingStep: 'Initiated',
    );
  }
}
