
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_up/sing_up_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/auth_page/sign_in_page.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/widgets/email_input_widget.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/widgets/login_button.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/widgets/password_input_widget.dart';

import '../../../core/di/service_locator.dart';
import '../../bloc/sign_up/sign_up_event.dart';
import '../../bloc/sign_up/sign_up_state.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  late SignUpBloc _signUpBloc;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _signUpBloc = SignUpBloc(signUpUsecase: sl());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_)=> _signUpBloc,
        child: Padding(padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    EmailInputWidget<SignUpBloc, SignUpState>(
                      hintText: 'User Name',
                      getEmail: (state) => state.userName,
                      onChanged: (context, value) {
                        context.read<SignUpBloc>().add(UserNameChange(userName: value));
                      },
                    ),
                    SizedBox(height: 16,),

                    EmailInputWidget<SignUpBloc, SignUpState>(
                      hintText: 'Email',
                      getEmail: (state) => state.email,
                      onChanged: (context, value) {
                        context.read<SignUpBloc>().add(SignUpEmailChange(email: value));
                      },
                    ),
                    SizedBox(height: 16,),

                    PasswordInputWidget<SignUpBloc, SignUpState>(
                        hintText: 'Password',
                        getPassword: (state)=> state.password,
                        onChange: (context, value){
                          context.read<SignUpBloc>().add(SignUpPasswordChange(password: value));
                        }
                    ),

                    SizedBox(height: 16,),
                   // CustomBtn(formKey: _formKey),
                   CustomBtn<SignUpBloc, SignUpState>(
                      buttonText: "Sign Up",
                      formKey: _formKey,
                      getResultState: (state) => state.resultState,
                      status: 'signup',
                      onEventPressed: (context) {
                        context.read<SignUpBloc>().add(SignUpBtn());
                      },
                    ),


                    SizedBox(height: 16,),
                    Row(
                      children: [
                        Text("Already Have and account?"),
                        SizedBox(width: 5,),
                        InkWell(
                          onTap:(){Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));} ,
                            child: Text("Login"))

                      ],
                    )

                  ],
                )
            ),
          ),
        ),

      ),
    );
  }
}

