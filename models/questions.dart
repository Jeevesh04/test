class Question {
  final String id;
  final String text;
  final String empathy;

  Question({required this.id, required this.text, required this.empathy});

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] ?? '',
      text: json['text'] ?? '',
      empathy: json['empathy'] ?? '',
    );
  }

  void operator [](String other) {}
}