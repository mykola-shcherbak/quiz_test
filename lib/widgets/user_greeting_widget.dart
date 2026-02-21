import 'package:dart_quiz/constants/color_constants.dart';
import 'package:dart_quiz/constants/text_constants.dart';
import 'package:flutter/material.dart';

class UserGreetingText extends StatelessWidget {
  const UserGreetingText({super.key, required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    final String text =
        '${TextConstants.userGreetingStart}  $name  ${TextConstants.userGreetingEnd}';
    return Text(
      text,
      style: const TextStyle(
        fontSize: 28,
        color: ColorConstants.lightText,
        height: 1,
      ),
    );
  }
}
