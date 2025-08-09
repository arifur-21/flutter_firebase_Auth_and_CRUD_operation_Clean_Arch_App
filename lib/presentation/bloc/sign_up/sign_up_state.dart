import 'package:equatable/equatable.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_in/auth_bloc.dart';


class SignUpState extends Equatable {

  final String email;
  final String password;
  final String userName;
  final String message;
  final ResultState resultState;

  SignUpState({
     this.email = '',
     this.password = '',
     this.userName = '',
    this.message = '',
    this.resultState = ResultState.initial
  });

  SignUpState copyWith({
    String? email,
    String? password,
    String? userName,
    String? message,
    ResultState? resultState,
  }) {
    return SignUpState(
        email: email ?? this.email,
        password: password ?? this.password,
        userName: userName ?? this.userName,
      message: message ?? this.message,
      resultState: resultState ?? this.resultState
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [email,password,userName,message];

}

