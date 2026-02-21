import 'package:dart_quiz/constants/color_constants.dart';
import 'package:flutter/material.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  const ProgressIndicatorWidget({
    super.key,
    required this.index,
    required this.length,
  });
  final int index;
  final int length;

  @override
  Widget build(BuildContext context) {
    const double size = 75;
    final double progress = index / length;
    return Stack(
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 4,
            color: ColorConstants.lightText,
            backgroundColor: ColorConstants.progressBackground,
          ),
        ),
        SizedBox(
          width: size,
          height: size,
          child: Center(
            child: Text(
              index.toString(),
              style: const TextStyle(
                color: ColorConstants.lightText,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
