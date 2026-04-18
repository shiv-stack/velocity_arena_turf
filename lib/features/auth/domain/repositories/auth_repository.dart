import '../entities/user_role.dart';

abstract class AuthRepository {
  Future<void> login({required String email, required String password});
  Future<void> signUp({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required UserRole role,
  });
  Future<void> logout();
  Future<UserRole?> getCurrentUserRole();
  Future<Map<String, dynamic>?> getCurrentUserProfile();
  Stream<UserRole?> get onAuthStateChanged;
}
