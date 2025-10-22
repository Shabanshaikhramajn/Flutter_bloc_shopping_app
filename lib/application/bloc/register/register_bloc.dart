
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/application/bloc/register/register_event.dart';
import 'package:shopping_app/application/bloc/register/register_state.dart';
import 'package:shopping_app/domain/utils/logger.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  RegisterBloc() : super(RegisterState()) {
    on<EmailChanged>(emailChanged);
    on<PasswordChanged>(passwordChanged);
    on<NameChanged>(nameChanged);
    on<TogglePasswordVisibility>(togglePasswordVisibility);
    on<RegisterSubmitEvent>(registerSubmittingEvent);
  }

  void emailChanged(EmailChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(email: event.email, errorMessage: null));
  }

  void passwordChanged(PasswordChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(password: event.password, errorMessage: null));
  }

  void nameChanged(NameChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(name: event.name, errorMessage: null));
  }

  void togglePasswordVisibility(
    TogglePasswordVisibility event,
    Emitter<RegisterState> emit,
  ) {
    emit(
      state.copyWith(
        obscurePassword: !state.obscurePassword,
        errorMessage: null,
      ),
    );
  }

  void registerSubmittingEvent(
    RegisterSubmitEvent event,
    Emitter<RegisterState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    try {
      UserCredential userCredential = await _auth
        .createUserWithEmailAndPassword(
            email: state.email,
            password: state.password,
          );
      await userCredential.user?.updateDisplayName(state.name);
      emit(
        state.copyWith(
          isSubmitting: false,
          isSuccess: true,
          errorMessage: null,
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
         logger.e("firebase catch ${e.toString()}");
      }
      String message = "something went wrong";
      if (e.code == 'email-already-is-use') {
        message = 'Email alreayd in use';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address';
      } else if (e.code == 'weak-password') {
        message = 'Passowrd is too weak';
      }
      emit(
        state.copyWith(
          isSuccess: false,
          isSubmitting: false,
          errorMessage: message,
        ),
      );
    } catch (e) {
        if (kDebugMode) {
        logger.e("catch ${e.toString()}");
      }
      emit(
        state.copyWith(
          isSubmitting: false,
          isSuccess: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
