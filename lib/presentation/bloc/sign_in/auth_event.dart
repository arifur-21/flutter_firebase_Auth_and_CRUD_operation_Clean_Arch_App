part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class EmailChange extends AuthEvent{
  final String email;
   EmailChange({required this.email});

  @override
  List<Object?> get props =>[email];

}

class EmailUnfocused extends AuthEvent{}

class PasswordChange extends AuthEvent{
  final String password;
  PasswordChange({required this.password});

  @override
  List<Object?> get props =>[password];

}
class PasswordUnfocused extends AuthEvent{}

class Login extends AuthEvent{}

class SignOUt extends AuthEvent{}
