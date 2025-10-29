class EvaluationResult {
  final List<String> disorders;
  final String summary;
  final String speechSummary;
  final String faceSummary;
  final String auSummary;

  EvaluationResult({
    required this.disorders,
    required this.summary,
    required this.speechSummary,
    required this.faceSummary,
    required this.auSummary,
  });

  factory EvaluationResult.fromJson(Map<String, dynamic> json) {
    return EvaluationResult(
      disorders: List<String>.from(json['disorders'] ?? []),
      summary: json['summary'] ?? '',
      speechSummary: json['speech_summary'] ?? '',
      faceSummary: json['face_summary'] ?? '',
      auSummary: json['au_summary'] ?? '',
    );
  }
}