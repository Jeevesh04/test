class AnalysisResult {
  final String entryId;
  final List<String> disorders;
  final String summary;

  AnalysisResult({
    required this.entryId,
    required this.disorders,
    required this.summary,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      entryId: json['entry_id'],
      disorders: List<String>.from(json['disorders']),
      summary: json['summary'],
    );
  }
}
