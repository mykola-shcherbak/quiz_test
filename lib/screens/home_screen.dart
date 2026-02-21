import 'package:dart_quiz/constants/text_constants.dart';
import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:dart_quiz/screens/questions_screen.dart';
import 'package:dart_quiz/widgets/custom_button_widget.dart';
import 'package:dart_quiz/widgets/custom_title_widget.dart';
import 'package:dart_quiz/widgets/user_name_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String name = context.watch<UserCubit>().state.name;
    int index = context.watch<QuizCubit>().state.currentQuestionIndex;

    void goToQuestionsScreen() => Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => QuestionsScreen()));

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            right: 25,
            top: 60,
            left: 25,
            bottom: 50,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  CustomTitleWidget(
                    fontSize: 100,
                    start: TextConstants.homeScreenTitleStart.toUpperCase(),
                    end: TextConstants.homeScreenTitleEnd.toUpperCase(),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    TextConstants.homeScreenDescription,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 60),
                  const UserNameTextField(),
                ],
              ),
              CustomButtonWidget(
                text: index == 0
                    ? TextConstants.startGameButton
                    : TextConstants.continueTheGame,
                onPressed: name.isNotEmpty ? goToQuestionsScreen : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
