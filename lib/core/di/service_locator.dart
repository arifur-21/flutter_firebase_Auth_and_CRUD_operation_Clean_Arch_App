import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/auth/sign_out.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/AddNoteUseCase.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/GetNotesUsecase.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/detete_note_use_case.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/usecases/note/update_note_use_case.dart';
import 'package:get_it/get_it.dart';

import '../../data/datasources/firebase_note_data_source.dart';
import '../../data/datasources/firebase_user_data_source.dart';
import '../../data/repositories/note_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repository/NoteRepository.dart';
import '../../domain/repository/UserRepository.dart';
import '../../domain/usecases/auth/SignUp.dart';
import '../../domain/usecases/auth/sign_in_use_case.dart';
import '../../presentation/bloc/note/note_bloc.dart';
import '../../presentation/bloc/sign_in/auth_bloc.dart';
import '../../presentation/bloc/sign_up/sing_up_bloc.dart';

final sl = GetIt.instance;

void init() {
  // Data Source
  sl.registerLazySingleton(() => FirebaseUserDataSource());
  sl.registerLazySingleton(() => FirebaseNoteDataSource());


  // Repository
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(sl()));
  // NOte Repository
  sl.registerLazySingleton<NoteRepository>(() => NoteRepositoryImpl(sl()));

  // Auth Use cases
  sl.registerLazySingleton(() => SignInUsecase(sl()));
  sl.registerLazySingleton(() => SignUp(sl()));

  // Note Use cases
  sl.registerLazySingleton(() => GetNotesUseCase(sl()));
  sl.registerLazySingleton(() => AddNoteUseCase(sl()));
  sl.registerLazySingleton(() => UpdateNoteUseCase(sl()));
  sl.registerLazySingleton(() => DeleteNoteUseCase(sl()));
  sl.registerLazySingleton(()=> SignOutUseCase(sl()));

  //Auth Bloc
  sl.registerFactory(() => AuthBloc(
    signInUsecase: sl(),
    signOut: sl()
  ));

  // SignUp Bloc
  sl.registerFactory(() => SignUpBloc(
    signUpUsecase: sl(),
  ));

  // Note Bloc
  sl.registerFactory(() => NoteBloc(
    getNotesUseCase: sl(),
    addNoteUseCase: sl(),
    updateNoteUseCase: sl(),
    deleteNoteUseCase: sl(),
  ));

}
