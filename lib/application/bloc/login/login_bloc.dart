
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/application/bloc/login/login_state.dart';

class LoignCubit extends Cubit<LoginState> {
  LoignCubit() : super(const LoginState());

  void emailChanged(String email) {
    emit(state.copyWith(email: email));
  }

   void togglePasswordVisiblity(bool value) {
    emit(state.copyWith(obscureText: !value));
  }

  void passwordChanged(String password) {
    emit(state.copyWith(password: password));
  }

  Future<void> submitLogin() async {
    if (state.email.isEmpty || state.password.isEmpty) {
      emit(state.copyWith(errorMessage: "Please fill in all fields"));
      return;
    }
    emit(state.copyWith(isLoading: true, errorMessage: null));

    await Future.delayed(const Duration(seconds: 2));
    if (state.email == "test@gmail.com" && state.password == "123456") {
      emit(state.copyWith(isLoading: false));
    } else {
      emit(
        state.copyWith(isLoading: false, errorMessage: "Invalid credentials"),
      );
    }
  }
}
