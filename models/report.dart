class Report {
  final String id;
  final String name;
  final String email;
  final DateTime createdAt;
  final String phase;
  final String status;
  final String summary;
  final List<String> disorders;
  final Map<String, String> answers;

  Report({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
    required this.phase,
    required this.status,
    required this.summary,
    required this.disorders,
    required this.answers,
  });

  // --- MODIFICATION: Add a factory constructor to parse JSON ---
  factory Report.fromJson(Map<String, dynamic> json) {
    return Report(
      // 1. ID - Use null coalescing if 'id' might be missing
      id: json['id'] ?? '',

      // 2. CREATED_AT - Needs robust null check and parsing
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(), // Provide a default if null
      // 3. Simple Strings - Use null coalescing to provide a default empty string
      name: json['name'] ?? 'Anonymous',
      email: json['email'] ?? '',
      phase: json['phase'] ?? 'N/A',
      status: json['status'] ?? 'unknown',
      summary: json['summary'] ?? '',

      // 4. LISTS - Must ensure the value is not null before casting/copying
      disorders: List<String>.from(json['disorders'] ?? []),

      // 5. MAPS - Must ensure the value is not null before casting/copying
      answers: Map<String, String>.from(json['answers'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      // Convert DateTime to ISO 8601 string for saving
      'created_at': createdAt.toIso8601String(),
      'phase': phase,
      'status': status,
      'summary': summary,
      'disorders': disorders,
      'answers': answers,
    };
  }
}
