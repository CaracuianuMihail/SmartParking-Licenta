import '../../domain/repositories/auth_repository.dart';
import '../../../../core/storage/token_storage.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl(this._remote, this._tokenStorage);

  @override
  Future<void> register(String email, String password, String confirmPassword) async {
    final res = await _remote.register(
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
    if (!res.ok) {
      throw Exception(res.message ?? 'Eroare la înregistrare.');
    }
  }

  @override
  Future<String> login(String email, String password) async {
    final res = await _remote.login(email: email, password: password);
    if (!res.ok || res.accessToken == null || res.accessToken!.isEmpty) {
      throw Exception(res.message ?? 'Eroare la logare.');
    }
    await _tokenStorage.saveToken(res.accessToken!);
    return res.accessToken!;
  }
}