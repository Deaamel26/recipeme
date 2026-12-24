/// Tiruan untuk Sprint 1. Sprint 2: diganti Firebase Auth.
class AuthService {
  Future<bool> login(String email, String password) async =>
      email.contains('@') && password.length >= 6;
}
