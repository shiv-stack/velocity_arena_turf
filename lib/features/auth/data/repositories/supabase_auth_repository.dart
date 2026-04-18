import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'package:velocity_arena/core/services/auth_service.dart';
import '../../domain/entities/user_role.dart';
import '../../domain/repositories/auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  final AuthService _authService = AuthService();
  final SupabaseClient _supabase = Supabase.instance.client;

  @override
  Future<void> login({required String email, required String password}) async {
    try {
      await _authService.signIn(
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
      // 1. Sign up the user using AuthService
      final response = await _authService.signUp(
        email: email,
        password: password,
        redirectTo: 'io.supabase.velocityarena://login-callback',
        metadata: {
          'full_name': fullName,
          'role': role.name,
          'phone': phoneNumber, // Storing phone in metadata for the trigger to use
        },
      );

      // 2. Treat as success if user exists, even if session is null (email confirmation ON)
      if (response.user == null) {
        throw 'Registration failed: No user returned from Supabase.';
      }

      // NOTE: Profile creation is now handled by a database trigger as requested.
      // We do NOT attempt client-side upsert here because it would fail without a session.
      
    } on AuthException catch (e) {
      throw _handleAuthError(e);
    } catch (e) {
      // Avoid generic "Registration failed" if it's not a connection issue
      if (e is String) throw e;
      throw 'Registration encountered an issue. Please check your connection and try again.';
    }
  }

  @override
  Future<void> logout() async {
    await _authService.signOut();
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
  Future<Map<String, dynamic>?> getCurrentUserProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    final profile = {
      'id': user.id,
      'email': user.email,
      'full_name': user.userMetadata?['full_name'] ?? 'Unknown Athlete',
      'role': user.userMetadata?['role'] ?? 'player',
      'phone': user.userMetadata?['phone'] ?? '',
    };

    return profile;
  }

  @override
  Stream<UserRole?> get onAuthStateChanged {
    return _authService.onAuthStateChange.asyncMap((data) async {
      final user = data.session?.user ?? _supabase.auth.currentUser;
      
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
    // Return the message from Supabase if it's descriptive, else map it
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
        // Supabase often provides good error messages in e.message
        if (e.message.contains('Email not confirmed')) {
          return 'Please confirm your email before logging in.';
        }
        return e.message;
    }
  }
}

