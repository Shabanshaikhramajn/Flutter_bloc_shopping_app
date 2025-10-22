import 'package:equatable/equatable.dart';

abstract class RegisterEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class NameChanged extends RegisterEvent {
  final String name;
  NameChanged(this.name);
  @override
  List<Object> get props => [name];
}

class EmailChanged extends RegisterEvent {
  final String email;
  EmailChanged(this.email);
  @override
  List<Object> get props => [email];
}

class PasswordChanged extends RegisterEvent {
  final String password;
  PasswordChanged(this.password);
  @override
  List<Object> get props => [password];
}

class TogglePasswordVisibility extends RegisterEvent {}

class RegisterSubmitEvent extends RegisterEvent {}
