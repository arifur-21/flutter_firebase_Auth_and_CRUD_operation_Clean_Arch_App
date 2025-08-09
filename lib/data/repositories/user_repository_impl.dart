
import '../../domain/entities/MyUser.dart';
import '../../domain/repository/UserRepository.dart';
import '../datasources/firebase_user_data_source.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseUserDataSource dataSource;

  UserRepositoryImpl(this.dataSource);


  @override

  Stream<User?> get user => dataSource.user;
  @override
  Future<void> signIn(String email, String password) {
    return dataSource.signIn(email, password);
  }

  @override
  Future<MyUser> singUp(MyUser myUser, String password) {
    print("repositor : ${myUser.email} $password");
    return dataSource.signUp(myUser, password);
  }

  @override
  Future<void> signOut()async {
   await dataSource.signOUt();
  }



}
