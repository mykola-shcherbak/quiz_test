import 'package:dart_quiz/constants/text_constants.dart';
import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:dart_quiz/screens/history_screen.dart';
import 'package:dart_quiz/screens/home_screen.dart';
import 'package:dart_quiz/widgets/custom_button_widget.dart';
import 'package:dart_quiz/widgets/custom_title_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void onTryAgainPressed() {
      context.read<UserCubit>().clearUser();
      context.read<QuizCubit>().clearResults();
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (context) => const HomeScreen()));
    }

    void onSeeAllPressed() => Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const HistoryScreen()));

    final int score = context.read<UserCubit>().state.score;
    final int maxScore = context.read<QuizCubit>().state.questions.length;

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              right: 25,
              top: 70,
              left: 25,
              bottom: 50,
            ),
            child: Column(
              children: [
                CustomTitleWidget(
                  fontSize: 60,
                  start: TextConstants.resultScreenTitleFirstLineStart
                      .toUpperCase(),
                  end: TextConstants.resultScreenTitleFirstLineEnd
                      .toUpperCase(),
                ),
                CustomTitleWidget(
                  fontSize: 78,
                  start: TextConstants.resultScreenTitleSecondLlineStart
                      .toUpperCase(),
                  end: TextConstants.resultScreenTitleSecondLlineEnd
                      .toUpperCase(),
                ),
                const SizedBox(height: 10),
                CustomTitleWidget(
                  fontSize: 60,
                  start: score.toString(),
                  end: '/$maxScore',
                ),

                Expanded(child: Container()),
                CustomButtonWidget(
                  text: TextConstants.tryAgain,
                  onPressed: onTryAgainPressed,
                ),
                const SizedBox(height: 20),
                CustomButtonWidget(
                  text: TextConstants.seeAllResults,
                  onPressed: onSeeAllPressed,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
