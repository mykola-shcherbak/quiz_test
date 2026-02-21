import 'package:dart_quiz/constants/color_constants.dart';
import 'package:dart_quiz/constants/text_constants.dart';
import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:dart_quiz/widgets/progress_indicator_widget.dart';
import 'package:dart_quiz/widgets/question_widget.dart';
import 'package:dart_quiz/widgets/user_greeting_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          color: ColorConstants.primary,
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  padding: const EdgeInsets.only(left: 20, top: 5),
                  onPressed: Navigator.of(context).pop,
                  icon: const Icon(
                    Icons.arrow_circle_left_outlined,
                    color: ColorConstants.lightText,
                    size: 45,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    child: BlocBuilder<QuizCubit, QuizState>(
                      builder: (context, state) {
                        int currentIndex = state.currentQuestionIndex;
                        Question currentQuestion =
                            state.questions[currentIndex];

                        bool isLlastQuestion =
                            currentIndex == state.questions.length - 1;
                        final String name = context
                            .read<UserCubit>()
                            .state
                            .name;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10),
                            UserGreetingText(name: name),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  TextConstants.questionsScreenTitle,
                                  style: TextStyle(
                                    color: ColorConstants.lightText,
                                    fontSize: 50,
                                    height: 1,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                ProgressIndicatorWidget(
                                  index: currentIndex,
                                  length: state.questions.length,
                                ),
                              ],
                            ),
                            SizedBox(height: 30),
                            QuestionWidget(
                              question: currentQuestion,
                              index: currentIndex,
                              isBlocked: state.isBlocked,
                              isLlastQuestion: isLlastQuestion,
                            ),
                            SizedBox(height: 30),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
