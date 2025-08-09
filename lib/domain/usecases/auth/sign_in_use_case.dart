
import '../../repository/UserRepository.dart';
class SignInUsecase{

  final UserRepository repository;

  SignInUsecase(this.repository);

  Future<void> call(String email, String password){
    print("test- $email $password");
    return repository.signIn(email, password);
  }
}