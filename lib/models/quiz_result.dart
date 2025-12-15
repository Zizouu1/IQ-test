enum IQCategory { gifted, highAverage, average, lowAverage, borderline }

class QuizResult {
  final int score;
  final int totalQuestions;
  final int correctAnswers;
  final DateTime date;

  QuizResult({
    required this.score,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.date,
  });

  IQCategory get category {
    if (score >= 130) return IQCategory.gifted;
    if (score >= 115) return IQCategory.highAverage;
    if (score >= 85) return IQCategory.average;
    if (score >= 70) return IQCategory.lowAverage;
    return IQCategory.borderline;
  }
}
