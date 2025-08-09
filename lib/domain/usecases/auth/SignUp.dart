import '../../entities/MyUser.dart';
import '../../repository/UserRepository.dart';

class SignUp {
  final UserRepository repository;
  SignUp(this.repository);

  Future<MyUser> call(MyUser user, String password) {
    return repository.singUp(user, password);
  }
}