import 'question.dart';

class QuizSession {
  const QuizSession({required this.quizTitle, required this.questions});

  final String quizTitle;
  final List<Question> questions;
}

class QuizResultArguments {
  const QuizResultArguments({required this.session, required this.score});

  final QuizSession session;
  final int score;

  int get totalQuestions => session.questions.length;
}
