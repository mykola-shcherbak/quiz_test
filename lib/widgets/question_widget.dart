import 'package:dart_quiz/constants/color_constants.dart';
import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/widgets/answers_widget.dart';
import 'package:dart_quiz/widgets/question_text_widget.dart';
import 'package:flutter/material.dart';

class QuestionWidget extends StatelessWidget {
  const QuestionWidget({
    super.key,
    required this.question,
    required this.index,
    required this.isBlocked,
    required this.isLlastQuestion,
  });
  final Question question;
  final int index;
  final bool isBlocked;
  final bool isLlastQuestion;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: ColorConstants.lightText,
          borderRadius: BorderRadiusDirectional.circular(32),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            QuestionTextWidget(text: question.questionText, index: index),
            AnswersWidget(
              answers: question.answers,
              currentIndex: index,
              isBlocked: isBlocked,
              selectedAnswer: question.selectedAnswer,
              isLlastQuestion: isLlastQuestion,
            ),
          ],
        ),
      ),
    );
  }
}
