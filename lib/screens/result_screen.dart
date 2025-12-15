import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';
import '../models/quiz_result.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // We shouldn't watch here effectively because the provider won't change after quiz end unless restarted
    final result = context.read<QuizProvider>().getResult();

    String getCategoryText(IQCategory category) {
      switch (category) {
        case IQCategory.gifted:
          return "Gifted";
        case IQCategory.highAverage:
          return "High Average";
        case IQCategory.average:
          return "Average";
        case IQCategory.lowAverage:
          return "Low Average";
        case IQCategory.borderline:
          return "Borderline";
      }
    }

    Color getCategoryColor(IQCategory category) {
      switch (category) {
        case IQCategory.gifted:
          return Colors.purple;
        case IQCategory.highAverage:
          return Colors.green;
        case IQCategory.average:
          return Colors.blue;
        case IQCategory.lowAverage:
          return Colors.orange;
        case IQCategory.borderline:
          return Colors.red;
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FadeInDown(
                child: const Text(
                  "Your Result",
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ZoomIn(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: getCategoryColor(
                          result.category,
                        ).withValues(alpha: 0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                    border: Border.all(
                      color: getCategoryColor(result.category),
                      width: 4,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Estimated IQ",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        "${result.score}",
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: getCategoryColor(result.category),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: Text(
                  getCategoryText(result.category),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: getCategoryColor(result.category),
                      ),
                ),
              ),
              const SizedBox(height: 16),
              FadeInUp(
                delay: const Duration(milliseconds: 500),
                child: Text(
                  "You answered ${result.correctAnswers} out of ${result.totalQuestions} questions correctly.",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              const Spacer(),
              FadeInUp(
                delay: const Duration(milliseconds: 700),
                child: ElevatedButton(
                  onPressed: () {
                    // Reset and go home. popUntil or pushAndRemoveUntil
                    context.read<QuizProvider>().startQuiz();
                    Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                            builder: (context) => const HomeScreen()),
                        (Route<dynamic> route) => false);
                  },
                  child: const Text("Retake Test"),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
