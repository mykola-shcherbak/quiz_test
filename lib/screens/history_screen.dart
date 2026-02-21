import 'package:dart_quiz/constants/color_constants.dart';
import 'package:dart_quiz/constants/text_constants.dart';
import 'package:dart_quiz/cubit/result_history_cubit.dart';
import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: historyScreenBackground),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(color: Colors.white),
          centerTitle: true,
          title: Text(
            TextConstants.resultsTitle,
            style: TextStyle(
              color: ColorConstants.lightText,
              fontWeight: FontWeight(600),
              fontSize: 24,
            ),
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<ResultHistoryCubit, ResultHistoryState>(
            builder: (context, state) {
              List<UserState> results = state.resultsHistory;
              results.sort((a, b) => b.score.compareTo(a.score));

              return Column(
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 20, right: 35),
                    height: 35,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          TextConstants.winnerName,
                          style: TextStyle(
                            color: ColorConstants.lightText,
                            fontSize: 24,
                            fontWeight: FontWeight(500),
                          ),
                        ),
                        Text(
                          TextConstants.score,
                          style: TextStyle(
                            color: ColorConstants.lightText,
                            fontSize: 24,
                            fontWeight: FontWeight(500),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(8),
                      itemCount: results.length,
                      separatorBuilder: (context, index) => SizedBox(height: 8),
                      itemBuilder: (BuildContext context, int index) {
                        String name = '${index + 1}  ${results[index].name}';
                        String score = results[index].score.toString();
                        return Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 1, color: Colors.black),
                            color: ColorConstants.primary,
                            gradient: containerBackground,
                          ),
                          padding: EdgeInsets.only(
                            top: 10,
                            bottom: 10,
                            left: 20,
                            right: 50,
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                name,
                                style: TextStyle(
                                  color: ColorConstants.lightText,
                                  fontSize: 24,
                                  fontWeight: FontWeight(500),
                                ),
                              ),
                              Text(
                                score,
                                style: TextStyle(
                                  color: ColorConstants.lightText,
                                  fontSize: 24,
                                  fontWeight: FontWeight(500),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
