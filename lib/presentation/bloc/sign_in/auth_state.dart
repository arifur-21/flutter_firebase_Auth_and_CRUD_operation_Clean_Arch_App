
import 'package:equatable/equatable.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_in/auth_bloc.dart';

class AuthState extends Equatable{
  final String email;
  final String password;
  final String message;
  final bool isLogin;
  final ResultState resultState;

  const AuthState({
    this.email = '',
    this.password ='',
    this.message = '',
    this.isLogin = false,
    this.resultState = ResultState.initial
});

  AuthState copyWith({
    String? email,
    String? password,
    String? message,
    bool? isLogin,
    ResultState? resultState
}){
    return AuthState(
      email: email ?? this.email,
      password: password ?? this.password,
      message: message ?? this.message,
        isLogin: isLogin ?? this.isLogin,
      resultState: resultState ?? this.resultState
    );
  }
  @override
  List<Object?> get props => [email,password,message];

}