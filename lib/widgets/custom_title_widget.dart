import 'package:dart_quiz/constants/color_constants.dart';
import 'package:flutter/material.dart';

class CustomTitleWidget extends StatelessWidget {
  const CustomTitleWidget({
    super.key,
    required this.fontSize,
    required this.start,
    required this.end,
  });
  final double fontSize;
  final String start;
  final String end;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          start.toUpperCase(),
          style: TextStyle(
            color: ColorConstants.accent,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            height: 1,
          ),
        ),
        Text(
          end.toUpperCase(),
          style: TextStyle(
            color: ColorConstants.primary,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            height: 1,
          ),
        ),
      ],
    );
  }
}
