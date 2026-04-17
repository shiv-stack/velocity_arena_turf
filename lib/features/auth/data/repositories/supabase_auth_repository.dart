import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/user_role.dart';
import '../../domain/repositories/auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  @override
  Future<void> login({required String email, required String password}) async {
    try {
      await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } on AuthException catch (e) {
      throw _handleAuthError(e);
    } catch (e) {
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  @override
  Future<void> signUp({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required UserRole role,
  }) async {
    try {
      // 1. Sign up the user in Supabase Auth
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        emailRedirectTo: 'io.supabase.velocityarena://login-callback',
        data: {
          'full_name': fullName,
          'role': role.name,
        },
      );

      final user = response.user;
      if (user != null) {
        // 2. Create the associated profile in the 'profiles' table
        await _supabase.from('profiles').upsert({
          'id': user.id,
          'full_name': fullName,
          'email': email,
          'role': role.name,
          'phone': phoneNumber,
          'updated_at': DateTime.now().toIso8601String(),
        });
      }
    } on AuthException catch (e) {
      throw _handleAuthError(e);
    } catch (e) {
      throw 'Registration failed. Check your connection.';
    }
  }

  @override
  Future<void> logout() async {
    await _supabase.auth.signOut();
  }

  @override
  Future<UserRole?> getCurrentUserRole() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    try {
      // First try to get it from metadata for speed
      final metadataRole = user.userMetadata?['role'];
      if (metadataRole != null) {
        return _parseRole(metadataRole);
      }

      // Fallback to database if metadata is missing
      final profile = await _supabase
          .from('profiles')
          .select('role')
          .eq('id', user.id)
          .single();
      
      return _parseRole(profile['role']);
    } catch (e) {
      return null;
    }
  }

  @override
  Stream<UserRole?> get onAuthStateChanged {
    return _supabase.auth.onAuthStateChange.asyncMap((data) async {
      final session = data.session;
      final user = session?.user ?? _supabase.auth.currentUser;
      
      if (user == null) return null;

      // Handle sign-in or relevant change
      if (data.event == AuthChangeEvent.signedIn || 
          data.event == AuthChangeEvent.tokenRefreshed ||
          data.event == AuthChangeEvent.initialSession) {
        return await getCurrentUserRole();
      }
      
      if (data.event == AuthChangeEvent.signedOut) {
        return null;
      }

      return await getCurrentUserRole();
    });
  }

  UserRole _parseRole(String roleStr) {
    if (roleStr == 'player') return UserRole.player;
    if (roleStr == 'turfOwner' || roleStr == 'owner') return UserRole.turfOwner;
    return UserRole.player;
  }

  String _handleAuthError(AuthException e) {
    switch (e.code) {
      case 'invalid_credentials':
        return 'Invalid email or password. Please verify and try again.';
      case 'email_exists':
        return 'This email is already part of the Velocity Arena roster.';
      case 'user_not_found':
        return 'No athlete found with these credentials.';
      case 'weak_password':
        return 'Password is too weak. Aim for at least 6 high-performance characters.';
      case 'network_error':
        return 'Connection error. Check your signal and try again.';
      default:
        return e.message;
    }
  }
}
