import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/note/note_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/note/note_event.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_in/auth_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/bloc/sign_up/sing_up_bloc.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/auth_page/sign_in_page.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/auth_page/sign_up_page.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/presentation/pages/note_page/note_page.dart';

import 'core/di/service_locator.dart' as di;

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  di.init();
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()),
        BlocProvider(create: (_) => di.sl<SignUpBloc>()),
        BlocProvider(create: (_) => di.sl<NoteBloc>()..add(LoadNotes())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );

  }
}



