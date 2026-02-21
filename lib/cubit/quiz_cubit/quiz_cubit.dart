import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dart_quiz/repositories/quiz_repository.dart';

part 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(InitialQuizState()) {
    getQuestions();
  }

  final QuizRepository quizRepository = QuizRepository();

  void getQuestions() {
    final List<Question> questions = quizRepository.getQuestions();
    emit(state.copyWith(questions: questions));
  }

  void clearResults() {
    final List<Question> questions = [
      ...state.questions,
    ].map((q) => q.copyWith(selectedAnswer: null)).toList();
    emit(
      state.copyWith(
        questions: questions,
        currentQuestionIndex: 0,
        isBlocked: false,
      ),
    );
  }

  void selectAnswer(Answer answer) {
    emit(state.copyWith(isBlocked: true));
    final List<Question> questions = [...state.questions];
    final int currentQuestionIndex = state.currentQuestionIndex;

    final Question solvedQuestion = questions[currentQuestionIndex].copyWith(
      selectedAnswer: answer,
    );
    questions[currentQuestionIndex] = solvedQuestion;
    emit(state.copyWith(questions: questions));
  }

  void goToNextQuestion() {
    final int newIndex = state.currentQuestionIndex + 1;

    emit(state.copyWith(currentQuestionIndex: newIndex, isBlocked: false));
  }
}
