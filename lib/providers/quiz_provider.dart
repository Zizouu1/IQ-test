import 'package:flutter/material.dart';
import '../models/question.dart';
import '../data/questions_data.dart' as data;
import '../models/quiz_result.dart';

class QuizProvider with ChangeNotifier {
  final List<Question> _questions = data.questions;
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isQuizFinished = false;
  int? _selectedOptionIndex;

  // Base IQ score + (Correct Answers * Multiplier)
  // Simple formula: 80 + (correct * 6) -> range 80 to 140
  final int _baseScore = 80;
  final int _scoreMultiplier = 6;

  List<Question> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  Question get currentQuestion => _questions[_currentQuestionIndex];
  bool get isQuizFinished => _isQuizFinished;
  int? get selectedOptionIndex => _selectedOptionIndex;
  int get totalQuestions => _questions.length;

  void startQuiz() {
    _currentQuestionIndex = 0;
    _score = 0;
    _isQuizFinished = false;
    _selectedOptionIndex = null;
    notifyListeners();
  }

  void answerQuestion(int optionIndex) {
    _selectedOptionIndex = optionIndex;
    notifyListeners();

    Future.delayed(const Duration(milliseconds: 800), () {
      if (optionIndex == currentQuestion.correctOptionIndex) {
        _score++;
      }

      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _selectedOptionIndex = null;
      } else {
        _isQuizFinished = true;
      }
      notifyListeners();
    });
  }

  QuizResult getResult() {
    int calculatedIQ = _baseScore + (_score * _scoreMultiplier);
    return QuizResult(
      score: calculatedIQ,
      totalQuestions: totalQuestions,
      correctAnswers: _score,
      date: DateTime.now(),
    );
  }
}
