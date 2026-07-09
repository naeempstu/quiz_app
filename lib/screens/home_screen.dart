import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../app_routes.dart';
import '../data/quiz_data.dart';
import '../models/question.dart';
import '../models/quiz_session.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openQuiz(
    BuildContext context, {
    required String title,
    required List<Question> questions,
  }) {
    Navigator.pushNamed(
      context,
      AppRoutes.quiz,
      arguments: QuizSession(quizTitle: title, questions: questions),
    );
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF6C4CF6);

    final quizCards = [
      _QuizCardData(
        title: 'Flutter Basics',
        subtitle: '${flutterBasicsQuestions.length} Questions',
        questions: flutterBasicsQuestions,
      ),
      _QuizCardData(
        title: 'General Knowledge',
        subtitle: '${generalKnowledgeQuestions.length} Questions',
        questions: generalKnowledgeQuestions,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quiz Home',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: purple,
        foregroundColor: Colors.white,
        onPressed: () {
          Fluttertoast.showToast(
            msg: 'Hello World',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.black87,
            textColor: Colors.white,
          );
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  Chip(label: Text('Science')),
                  Chip(label: Text('Math')),
                  Chip(label: Text('History')),
                  Chip(label: Text('Sports')),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 16),
              const Text(
                'Available Quizzes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.builder(
                  itemCount: quizCards.length,
                  itemBuilder: (context, index) {
                    final quiz = quizCards[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 14),
                      elevation: 2,
                      shadowColor: Colors.black.withValues(alpha: 0.08),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        title: Text(
                          quiz.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            quiz.subtitle,
                            style: const TextStyle(
                              color: Color(0xFF6E6E6E),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 18,
                          color: purple,
                        ),
                        onTap: () => _openQuiz(
                          context,
                          title: quiz.title,
                          questions: quiz.questions,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizCardData {
  const _QuizCardData({
    required this.title,
    required this.subtitle,
    required this.questions,
  });

  final String title;
  final String subtitle;
  final List<Question> questions;
}
