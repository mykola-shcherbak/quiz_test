import 'package:dart_quiz/constants/color_constants.dart';
import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/cubit/result_history_cubit.dart';
import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:dart_quiz/screens/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnswerWidget extends StatelessWidget {
  const AnswerWidget({
    super.key,
    required this.answer,
    this.backgroundColor,
    this.icon,
    required this.isFocused,
    required this.isBlocked,
    required this.isLlastQuestion,
  });

  final Answer answer;
  final Color? backgroundColor;
  final Icon? icon;
  final bool isFocused;
  final bool isBlocked;
  final bool isLlastQuestion;

  @override
  Widget build(BuildContext context) {
    final QuizCubit quizCubit = context.read<QuizCubit>();
    final UserCubit userCubit = context.read<UserCubit>();
    final ResultHistoryCubit historyCubit = context.read<ResultHistoryCubit>();

    const double height = 55;
    final BorderRadius borderRadius = BorderRadius.circular(height / 2);

    void goToResultScreen() {
      final UserState user = context.read<UserCubit>().state;
      historyCubit.addResaltToHistory(user);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const ResultScreen()),
      );
    }

    void selectAnswer() {
      quizCubit.selectAnswer(answer);
      if (answer.isCorrect) {
        userCubit.addScore();
      }
      Future.delayed(
        Duration(milliseconds: 500),
        () =>
            isLlastQuestion ? goToResultScreen() : quizCubit.goToNextQuestion(),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius,
        ),
        child: ElevatedButton(
          onPressed: isBlocked ? null : selectAnswer,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.only(
              right: 15,
              left: 20,
              top: 5,
              bottom: 5,
            ),
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            side: BorderSide.none,
            minimumSize: const Size(double.infinity, height),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  answer.text,
                  overflow: TextOverflow.clip,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isFocused
                        ? ColorConstants.lightText
                        : ColorConstants.darkText,
                  ),
                ),
              ),
              icon ?? Container(),
            ],
          ),
        ),
      ),
    );
  }
}
