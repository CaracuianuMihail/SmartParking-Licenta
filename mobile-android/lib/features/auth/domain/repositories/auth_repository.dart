abstract class AuthRepository {
  Future<String> login(String email, String password); // return token
  Future<void> register(String email, String password, String confirmPassword);
}