import 'dart:developer' as developer;
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Full log of Supabase Auth response for debugging
  void _logResponse(String method, AuthResponse response) {
    developer.log('--- Supabase Auth Response ($method) ---');
    developer.log('User ID: ${response.user?.id}');
    developer.log('User Email: ${response.user?.email}');
    developer.log('Session exists: ${response.session != null}');
    developer.log('Metadata: ${response.user?.userMetadata}');
    developer.log('----------------------------------------');
  }

  /// Signup with Email and Password
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required Map<String, dynamic> metadata,
    String? redirectTo,
  }) async {
    try {
      developer.log('Attempting signup for: $email');
      
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: metadata,
        emailRedirectTo: redirectTo,
      );

      _logResponse('signUp', response);
      return response;
    } on AuthException catch (e) {
      developer.log('AuthException during signUp: ${e.message}', error: e);
      rethrow;
    } catch (e) {
      developer.log('Unexpected error during signUp', error: e);
      rethrow;
    }
  }

  /// Login with Email and Password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      developer.log('Attempting signin for: $email');
      
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      _logResponse('signIn', response);
      return response;
    } on AuthException catch (e) {
      developer.log('AuthException during signIn: ${e.message}', error: e);
      rethrow;
    } catch (e) {
      developer.log('Unexpected error during signIn', error: e);
      rethrow;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    developer.log('Signing out...');
    await _supabase.auth.signOut();
  }

  /// Get current session
  Session? get currentSession => _supabase.auth.currentSession;

  /// Get current user
  User? get currentUser => _supabase.auth.currentUser;

  /// Stream of auth state changes with logging
  Stream<AuthState> get onAuthStateChange {
    return _supabase.auth.onAuthStateChange.map((data) {
      developer.log('Auth State Changed: ${data.event}');
      if (data.session != null) {
        developer.log('Session User: ${data.session!.user.email}');
      }
      return data;
    });
  }
}
