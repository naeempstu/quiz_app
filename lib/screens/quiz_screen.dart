import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../models/question.dart';
import '../models/quiz_session.dart';
import '../widgets/option_card.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.session});

  final QuizSession session;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final Map<int, int> _selectedAnswers = {};
  int _currentQuestionIndex = 0;

  Question get _currentQuestion =>
      widget.session.questions[_currentQuestionIndex];

  int? get _selectedOptionForCurrentQuestion =>
      _selectedAnswers[_currentQuestionIndex];

  void _selectOption(int optionIndex) {
    setState(() {
      _selectedAnswers[_currentQuestionIndex] = optionIndex;
    });
  }

  void _goToPreviousQuestion() {
    if (_currentQuestionIndex == 0) {
      return;
    }

    setState(() {
      _currentQuestionIndex--;
    });
  }

  void _goToNextQuestion() {
    if (_currentQuestionIndex >= widget.session.questions.length - 1) {
      _submitQuiz();
      return;
    }

    setState(() {
      _currentQuestionIndex++;
    });
  }

  void _submitQuiz() {
    final score = _selectedAnswers.entries.where((entry) {
      final question = widget.session.questions[entry.key];
      return question.correctAnswerIndex == entry.value;
    }).length;

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.result,
      arguments: QuizResultArguments(session: widget.session, score: score),
    );
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF6C4CF6);
    final totalQuestions = widget.session.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quiz',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Question ${_currentQuestionIndex + 1}/$totalQuestions',
                style: const TextStyle(
                  color: Color(0xFF6E6E6E),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Card(
                  elevation: 2,
                  shadowColor: Colors.black.withValues(alpha: 0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _currentQuestion.questionText,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Flexible(
                          child: ListView.builder(
                            itemCount: _currentQuestion.options.length,
                            itemBuilder: (context, index) {
                              return OptionCard(
                                title: _currentQuestion.options[index],
                                value: index,
                                groupValue: _selectedOptionForCurrentQuestion,
                                onSelected: _selectOption,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _currentQuestionIndex == 0
                          ? null
                          : _goToPreviousQuestion,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: purple),
                        foregroundColor: purple,
                      ),
                      child: const Text(
                        'Previous',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _goToNextQuestion,
                      child: Text(
                        _currentQuestionIndex == totalQuestions - 1
                            ? 'Submit'
                            : 'Next',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
