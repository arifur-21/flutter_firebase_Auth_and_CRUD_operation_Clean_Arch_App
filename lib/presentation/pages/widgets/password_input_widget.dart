import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_up/sign_up_state.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_up/sing_up_bloc.dart';

import '../../bloc/sign_in/auth_state.dart';
import '../../bloc/sign_up/sign_up_event.dart';

class PasswordInputWidget<B extends BlocBase<S>, S> extends StatelessWidget {
  final String hintText;
  final String Function(S State) getPassword;
  final void Function(BuildContext context, String value) onChange;

  const PasswordInputWidget({
    super.key,
    required this.hintText,
    required this.getPassword,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, S>(
      buildWhen: (previous, current) =>
      getPassword(previous) != getPassword(current),
      builder: (context, state) {
        return TextFormField(
          keyboardType: TextInputType.text,
          obscureText: true,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(),
          ),
          onChanged: (value) => onChange(context,value),

          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Enter password";
            }
            if (value.length < 6) {
              return "please enter password greater then 6 character";
            }
            return null;
          },
          onFieldSubmitted: (value) {},
        );
        ;
      },
    );
  }
}