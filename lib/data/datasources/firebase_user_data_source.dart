import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/MyUser.dart';


class FirebaseUserDataSource {
  final FirebaseAuth _auth;
  final CollectionReference usersCollection;

  FirebaseUserDataSource({FirebaseAuth? auth})
      : _auth = auth ?? FirebaseAuth.instance,
        usersCollection = FirebaseFirestore.instance.collection('users');

  Stream<User?> get user => _auth.authStateChanges();

  Future<void> signIn(String email, String password) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<MyUser> signUp(MyUser user, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
        email: user.email, password: password);

    final String uid = credential.user?.uid ?? '';
    usersCollection.doc(uid).set({
      'userId': uid,
      'email': user.email,
      'name': user.name,
    });
    return user.copyWith(userId: credential.user!.uid);
  }


  Future<void> signOUt()async{
    await _auth.signOut();

  }



  Future<void> setUserData(MyUser user) {
    return usersCollection.doc(user.userId).set({
      'userId': user.userId,
      'email': user.email,
      'name': user.name,
    });
  }
}
