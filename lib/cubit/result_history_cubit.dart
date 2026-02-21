import 'package:dart_quiz/cubit/user_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResultHistoryCubit extends Cubit<ResultHistoryState> {
  ResultHistoryCubit() : super(InitialResultHistory());

  void addResaltToHistory(UserState result) {
    List<UserState> results = [...state.resultsHistory, result];
    emit(state.copyWith(resultsHistory: results));
  }
}

class ResultHistoryState {
  final List<UserState> resultsHistory;
  ResultHistoryState({required this.resultsHistory});

  ResultHistoryState copyWith({List<UserState>? resultsHistory}) {
    return ResultHistoryState(
      resultsHistory: resultsHistory ?? this.resultsHistory,
    );
  }
}

class InitialResultHistory extends ResultHistoryState {
  InitialResultHistory() : super(resultsHistory: []);
}
