import 'package:dart_quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:dart_quiz/cubit/result_history_cubit.dart';
import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:dart_quiz/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => UserCubit()),
        BlocProvider(create: (BuildContext context) => QuizCubit()),
        BlocProvider(create: (BuildContext context) => ResultHistoryCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
