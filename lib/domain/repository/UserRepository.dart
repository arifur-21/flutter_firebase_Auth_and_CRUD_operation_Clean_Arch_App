
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_firebase_bloc_clean_architecutre_app/domain/entities/MyUser.dart';
abstract class UserRepository{

  Stream<User?> get user;

  Future<void> signIn(String email, String password);
  Future<MyUser> singUp(MyUser myUser, String password);
  Future<void> signOut();




}