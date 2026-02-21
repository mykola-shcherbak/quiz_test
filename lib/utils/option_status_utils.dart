import 'package:dart_quiz/constants/color_constants.dart';
import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:flutter/material.dart';

Color getButtonBackgroundColor(Answer answer, Answer? selectedAnswer) {
  if (selectedAnswer == null) {
    return ColorConstants.lightBackground;
  } else if (answer.isCorrect) {
    return ColorConstants.primary;
  } else if (!answer.isCorrect && answer == selectedAnswer) {
    return ColorConstants.errorBackground;
  } else {
    return ColorConstants.lightBackground;
  }
}

Icon? getIconTheme(Answer answer, Answer? selectedAnswer) {
  if (!answer.isCorrect && answer == selectedAnswer) {
    return const Icon(Icons.close, color: ColorConstants.lightText, size: 28);
  } else if (answer.isCorrect && answer == selectedAnswer) {
    return const Icon(Icons.check, color: ColorConstants.lightText, size: 28);
  } else {
    return null;
  }
}

bool getIsAnswerFocused(Answer answer, Answer? selectedAnswer) {
  return answer == selectedAnswer || answer.isCorrect && selectedAnswer != null;
}
