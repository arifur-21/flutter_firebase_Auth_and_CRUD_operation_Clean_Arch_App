
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/auth/sign_out.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_in/auth_state.dart';
import '../../../domain/usecases/auth/sign_in_use_case.dart';


part 'auth_event.dart';
part '../../../core/result_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignInUsecase signInUsecase;
  final SignOutUseCase signOut;

  AuthBloc({
    required this.signInUsecase,
    required this.signOut

  }) : super(const AuthState()) {
  on<EmailChange>(_onEmailChange);
  on<PasswordChange>(_onPasswordChange);
  on<Login>(_loginUser);
  on<SignOUt>((event,emit)async{
    emit(state.copyWith(resultState: ResultState.loading));
    await signOut();
  });

}

void _onEmailChange(EmailChange event, Emitter<AuthState>emit){
  emit(
      state.copyWith(email: event.email)
  );

}

void _onPasswordChange(PasswordChange event, Emitter<AuthState> emit){
  emit(state.copyWith(password: event.password));
}

void _loginUser(Login event, Emitter<AuthState> emit)async{
    emit(state.copyWith(resultState: ResultState.loading));
    try{
      await signInUsecase(state.email, state.password);
      emit(state.copyWith(resultState: ResultState.success, message: "Successful"));
    }catch(e){
      emit(state.copyWith(resultState: ResultState.error, message: e.toString()));
    }


}
}
