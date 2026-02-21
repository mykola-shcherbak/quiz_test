import 'package:dart_quiz/constants/color_constants.dart';
import 'package:dart_quiz/constants/text_constants.dart';
import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserNameTextField extends StatelessWidget {
  const UserNameTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLength: 15,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 22),
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.all(10),
        hintText: TextConstants.nameHint,
        hintStyle: TextStyle(fontSize: 22),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants.darkBackground,
            width: 1,
          ),
          borderRadius: BorderRadius.all(Radius.circular(30)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstants.primary, width: 2),
          borderRadius: BorderRadius.all(Radius.circular(30)),
        ),
      ),
      onChanged: (value) {
        context.read<UserCubit>().setName(value);
      },
    );
  }
}
