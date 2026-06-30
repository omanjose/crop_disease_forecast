import '../models/user_model.dart';
import '../services/auth_services.dart';


class AuthRepository {
  final _authService = AuthService();

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    return await _authService.login(email, password);
  }

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String farmLocation,
  }) async {
    return await _authService.signUp(
      name: name,
      email: email,
      password: password,
      phone: phone,
      farmLocation: farmLocation,
    );
  }

  Future<UserModel?> getCurrentUser() async {
    return await _authService.getCurrentUser();
  }

  Future<void> logout() async {
    await _authService.logout();
  }
}