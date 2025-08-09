import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/entities/MyUser.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_in/auth_bloc.dart' show ResultState;
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_up/sign_up_event.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_up/sign_up_state.dart';

import '../../../domain/usecases/auth/SignUp.dart';


class SignUpBloc extends Bloc<SignUpEvent, SignUpState>{
  final SignUp signUpUsecase;


  SignUpBloc({required this.signUpUsecase}) : super(SignUpState()){

    on<SignUpEmailChange>(_onEmailChange);
    on<SignUpPasswordChange>(_onPasswordChange);
    on<UserNameChange>(_onUserNameChange);
    on<SignUpBtn>(_loginUser);
  }

  void _onUserNameChange(UserNameChange event, Emitter<SignUpState> emit){
    emit(state.copyWith(userName: event.userName));
  }
  void _onEmailChange(SignUpEmailChange event, Emitter<SignUpState> emit){
    emit(state.copyWith(email: event.email));

  }

  void _onPasswordChange(SignUpPasswordChange event, Emitter<SignUpState> emit){
    emit(state.copyWith(password: event.password));
  }


  void _loginUser(SignUpBtn event, Emitter<SignUpState> emit)async{

    emit(state.copyWith(resultState: ResultState.loading));
    try{
      MyUser myUser = MyUser(email: state.email, name: state.userName);
      await signUpUsecase(myUser, state.password);
      emit(state.copyWith(resultState: ResultState.success, message: "Signup successful"));
    }catch(e){
      emit(state.copyWith(resultState: ResultState.error, message: e.toString()));
    }


  }

}