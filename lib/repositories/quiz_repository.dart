import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/service/questions_service.dart';

class QuizRepository {
  final QuestionsService questionsService = QuestionsService();
  List<Question> getQuestions() {
    return questionsService.questions
        .map((question) => Question.fromMap(question))
        .toList();
  }
}
