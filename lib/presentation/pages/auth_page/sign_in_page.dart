
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/home_page/home_screen.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/auth_page/sign_up_page.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/widgets/email_input_widget.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/widgets/login_button.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/widgets/password_input_widget.dart';

import '../../../core/di/service_locator.dart';
import '../../bloc/sign_in/auth_bloc.dart';
import '../../bloc/sign_in/auth_state.dart';
import '../../bloc/sign_up/sign_up_event.dart';
import '../../bloc/sign_up/sign_up_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<LoginPage> {

  late AuthBloc _authBloc;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _authBloc = AuthBloc(signInUsecase: sl(), signOut: sl());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_)=> _authBloc,
        child: Padding(padding: const EdgeInsets.all(20),
          child: Form(
              key: _formKey,
              child: Column(
                children: [

                  EmailInputWidget<AuthBloc, AuthState>(
                    hintText: 'Email',
                    getEmail: (state) => state.email,
                    onChanged: (context, value) {
                      context.read<AuthBloc>().add(EmailChange(email: value));
                    },
                  ),
                  SizedBox(height: 16,),

                  PasswordInputWidget<AuthBloc, AuthState>(
                      hintText: 'Password',
                      getPassword: (state)=> state.password,
                      onChange: (context, value){
                        context.read<AuthBloc>().add(PasswordChange(password: value));
                      }
                  ),

                  SizedBox(height: 16,),

                  CustomBtn<AuthBloc, AuthState>(
                    buttonText: "login",
                    formKey: _formKey,
                    getResultState: (state) => state.resultState,
                    status: 'login',
                    onEventPressed: (context) {
                      context.read<AuthBloc>().add(Login());
                    },
                  ),

                  SizedBox(height: 16,),
                  Row(
                    children: [
                      Text("Already Have and account?"),
                      SizedBox(width: 5,),
                      InkWell(
                          onTap:(){Navigator.push(context, MaterialPageRoute(builder: (context)=> SignUpPage()));} ,
                          child: Text("Login"))

                    ],
                  )

                ],
              )
          ),
        ),

      ),
    );
  }
}

