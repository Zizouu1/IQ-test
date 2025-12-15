class Question {
  final int id;
  final String text;
  final List<String> options;
  final int correctOptionIndex; // 0-based index
  final String? explanation;

  Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctOptionIndex,
    this.explanation,
  });
}
