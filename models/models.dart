import 'report.dart'; 
class Reports {
  final String id;
  final String name;
  final String email;
  final String phase;
  final String status;
  final DateTime createdAt;

  Reports({
    required this.id,
    required this.name,
    required this.email,
    required this.phase,
    required this.status,
    required this.createdAt,
  });

  factory Reports.fromJson(Map<String, dynamic> json) {
    return Reports(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Anonymous',
      email: json['email'] ?? 'No email',
      phase: json['phase'] ?? 'N/A',
      status: json['status'] ?? 'unknown',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }
  factory Reports.fromFullReport(Report fullReport) {
    return Reports(
      id: fullReport.id,
      name: fullReport.name,
      email: fullReport.email,
      phase: fullReport.phase,
      status: fullReport.status,
      createdAt: fullReport.createdAt,
    );
  }
}

// ignore: camel_case_types
class Phase2Home {
  final String title;
  final String description;
  final String iconPath;
  final String disorder;

  Phase2Home({required this.title, required this.description, required this.iconPath, required this.disorder});
}
