import '../../repository/UserRepository.dart';

class SignOutUseCase{
  final UserRepository repository;

  SignOutUseCase(this.repository);

  Future<void> call() async {
    return await repository.signOut();
  }
}