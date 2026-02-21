import 'package:flutter_bloc/flutter_bloc.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserState(name: '', score: 0));

  void setName(String name) {
    emit(state.copyWith(name: name));
  }

  void addScore() {
    emit(state.copyWith(score: state.score + 1));
  }

  void clearUser() {
    emit(state.copyWith(name: '', score: 0));
  }
}

class UserState {
  String name;
  int score;
  UserState({required this.name, required this.score});

  UserState copyWith({String? name, int? score}) {
    return UserState(name: name ?? this.name, score: score ?? this.score);
  }
}
