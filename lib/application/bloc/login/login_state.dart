import 'package:equatable/equatable.dart';

class LoginState extends Equatable {
  final String email;
  final String password;
  final bool isLoading;
  final String? errorMessage;
  final bool obscureText;
  final bool isSuccess;

  const LoginState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.errorMessage,
    this.obscureText = true,
    this.isSuccess = false
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    String? errorMessage,
    bool? obscureText,
    bool? isSuccess
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      obscureText: obscureText ?? this.obscureText ,
      isSuccess: isSuccess ?? false
    );
  }

  @override
  List<Object?> get props => [email, password, isLoading, errorMessage, obscureText, isSuccess];
}
