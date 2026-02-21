part of 'quiz_cubit.dart';

class QuizState {
  final List<Question> questions;
  final int currentQuestionIndex;
  final bool isBlocked;

  const QuizState({
    required this.questions,
    required this.currentQuestionIndex,
    required this.isBlocked,
  });

  QuizState copyWith({
    List<Question>? questions,
    int? currentQuestionIndex,
    bool? isBlocked,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      isBlocked: isBlocked ?? this.isBlocked,
    );
  }
}

class InitialQuizState extends QuizState {
  InitialQuizState()
    : super(questions: [], currentQuestionIndex: 0, isBlocked: false);
}

class Answer {
  final String text;
  final bool isCorrect;
  const Answer({required this.text, required this.isCorrect});

  factory Answer.fromMap(Map<String, dynamic> map) {
    return Answer(
      text: map['text'] as String,
      isCorrect: map['isCorrect'] as bool,
    );
  }
}

class Question {
  final String questionText;
  final List<Answer> answers;
  final Answer? selectedAnswer;
  const Question({
    required this.questionText,
    required this.answers,
    required this.selectedAnswer,
  });

  Question copyWith({
    String? questionText,
    List<Answer>? answers,
    Answer? selectedAnswer,
  }) {
    return Question(
      questionText: questionText ?? this.questionText,
      answers: answers ?? this.answers,
      selectedAnswer: selectedAnswer,
    );
  }

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      questionText: map['questionText'],
      answers: List<Answer>.from(
        map['answers'].map<Answer>(
          (x) => Answer.fromMap(x as Map<String, dynamic>),
        ),
      ),
      selectedAnswer: null,
    );
  }
}
