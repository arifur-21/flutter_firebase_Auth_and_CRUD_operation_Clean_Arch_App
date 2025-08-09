import 'package:equatable/equatable.dart';

abstract class SignUpEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserNameChange extends SignUpEvent {
  final String userName;
  UserNameChange({required this.userName});

  @override
  List<Object?> get props => [userName];
}

class SignUpEmailChange extends SignUpEvent {
  final String email;
  SignUpEmailChange({required this.email});

  @override
  List<Object?> get props => [email];
}

class SignUpPasswordChange extends SignUpEvent {
  final String password;
  SignUpPasswordChange({required this.password});

  @override
  List<Object?> get props => [password];
}

class SignUpBtn extends SignUpEvent {
  @override
  List<Object?> get props => [];
}

