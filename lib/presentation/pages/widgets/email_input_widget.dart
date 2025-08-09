import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class EmailInputWidget<B extends BlocBase<S>, S> extends StatelessWidget {
  final String hintText;
  final String Function(S state) getEmail;
  final void Function(BuildContext context, String value) onChanged;

  const EmailInputWidget({
    super.key,
    required this.hintText,
    required this.getEmail,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, S>(
      buildWhen: (previous, current) => getEmail(previous) != getEmail(current),
      builder: (context, state) {
        return TextFormField(
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: hintText,
            border: const OutlineInputBorder(),
          ),
          onChanged: (value){
            print("email value : $value");
            onChanged(context, value);
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Enter email';
            }
            return null;
          },
        );
      },
    );
  }
}