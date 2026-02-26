import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repo;
  RegisterUseCase(this.repo);

  Future<void> call(String email, String pass, String confirm) =>
      repo.register(email, pass, confirm);
}