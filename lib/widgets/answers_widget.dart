import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/utils/option_status_utils.dart';
import 'package:dart_quiz/widgets/answer_widget.dart';
import 'package:flutter/material.dart';

class AnswersWidget extends StatelessWidget {
  const AnswersWidget({
    super.key,
    required this.answers,
    required this.isBlocked,
    this.selectedAnswer,
    required this.currentIndex,
    required this.isLlastQuestion,
  });
  final List<Answer> answers;
  final bool isBlocked;
  final Answer? selectedAnswer;
  final int currentIndex;
  final bool isLlastQuestion;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 800),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: ListView.builder(
        shrinkWrap: true,
        padding: const EdgeInsets.only(top: 0),
        itemCount: answers.length,
        itemBuilder: (context, index) {
          final Answer answer = answers[index];

          final Color backgroundColor = getButtonBackgroundColor(
            answer,
            selectedAnswer,
          );
          final Icon? icon = getIconTheme(answer, selectedAnswer);
          final bool isFocused = getIsAnswerFocused(answer, selectedAnswer);

          return AnswerWidget(
            answer: answer,
            backgroundColor: backgroundColor,
            icon: icon,
            isFocused: isFocused,
            isBlocked: isBlocked,
            isLlastQuestion: isLlastQuestion,
          );
        },
        key: ValueKey<int>(currentIndex),
      ),
    );
  }
}
