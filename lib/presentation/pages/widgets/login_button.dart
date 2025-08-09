import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/core/flusher_bar_helpe.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/auth_page/sign_in_page.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/note_page/note_page.dart';

import '../../bloc/sign_in/auth_bloc.dart';
import '../../bloc/sign_up/sign_up_event.dart';
import '../../bloc/sign_up/sign_up_state.dart';
import '../../bloc/sign_up/sing_up_bloc.dart';
import '../home_page/home_screen.dart';

class CustomBtn<B extends BlocBase<S>, S> extends StatelessWidget {

  final String buttonText;
  final dynamic formKey;
  final ResultState Function(S state) getResultState;
  final String status;
  final void Function(BuildContext context) onEventPressed;

  const CustomBtn({
    super.key,
    required this.buttonText,
    required this.formKey,
    required this.getResultState,
    required this.onEventPressed,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<B, S>(
        listenWhen: (previous, current) =>
        getResultState(previous) != getResultState(current),
        listener: (context, state){
          final result = getResultState(state);
          if(result == ResultState.error){
            FlushBarHelper.flushBarMessage(status == 'login' ? "User Login Failed" : "User Signup Failed", context);
          }
          if(result == ResultState.success){
            FlushBarHelper.flushBarMessage(status == 'login' ? "Login Successful" : "Signup Successful", context);
            if(status == 'login'){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> NotePage()));

            }if(status == 'signup'){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));

            }
          }
        },
        child: BlocBuilder<B, S>(
            buildWhen: (previous, current) =>
            getResultState(previous) != getResultState(current),
            builder: (context, state){

              return ElevatedButton(onPressed: (){
                if(formKey.currentState!.validate()){
                  onEventPressed(context);
                }
              }, child: state == ResultState.loading ? CircularProgressIndicator() : Text(status == 'login' ? "Login" : "Signup",));
            })
    );
  }
}
/*
class CustomBtn<B extends BlocBase<S>, S> extends StatelessWidget {
  final String buttonText;
  final dynamic formKey;
  final ResultState Function(S state) getResultState;
  final String status;
  final void Function(BuildContext context) onEventPressed;

  const CustomBtn({
    super.key,
    required this.buttonText,
    required this.formKey,
    required this.getResultState,
    required this.onEventPressed,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<B, S>(
      listenWhen: (previous, current) =>
      getResultState(previous) != getResultState(current),
      listener: (context, state) {
        print("result status ---------------------");
        final result = getResultState(state);
        print("result status $result");
        if (result == ResultState.error) {

          FlushBarHelper.flushBarMessage("error occurred", context);
        }
        if (result == ResultState.success) {
          print("result status $result");
          FlushBarHelper.flushBarMessage(
              "successful", context);
        }
        Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
        */
/*if(status == 'login'){
          onEventPressed(context);
          Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
        }if(status == 'signup'){
          onEventPressed(context);
          Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
        }*//*

      },
      child: BlocBuilder<B, S>(
        builder: (context, state) {
          final result = getResultState(state);
          return ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate()) {
                  onEventPressed(context);
              }
            },
            child: result == ResultState.loading
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ) : Text(buttonText),
          );
        },
      ),
    );
  }
}*/
