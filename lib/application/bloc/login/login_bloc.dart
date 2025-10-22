
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/application/bloc/login/login_state.dart';
import 'package:shopping_app/domain/utils/logger.dart';

class LoignCubit extends Cubit<LoginState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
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
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));
    try{
        final userCredentials = await _auth.signInWithEmailAndPassword(
            email: state.email.trim(), password: state.password);

        emit(state.copyWith(isLoading: false,errorMessage: null, isSuccess:  true));

    } on FirebaseAuthException catch (e){
      if (kDebugMode) {
        logger.e("firebase catch ${e.toString()}");
      }
      // Handle specific Firebase errors
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'No user found for that email.';
          break;
        case 'wrong-password':
          message = 'Wrong password provided.';
          break;
        case 'invalid-email':
          message = 'Invalid email address.';
          break;
        default:
          message = 'Login failed. Please try again.';
      }
      emit(state.copyWith(isLoading: false, errorMessage: message, isSuccess: false));
    } catch(e){
      if (kDebugMode) {
        logger.e("catch ${e.toString()}");
      }
      emit(state.copyWith(
          isLoading: false, errorMessage: 'Something went wrong.', isSuccess: false));
    }

  }
}
