import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/auth.dart' as app_auth;

class AuthService extends ChangeNotifier {
  app_auth.AuthState _authState = app_auth.AuthState();
  bool _isLoading = false;

  final SupabaseClient _supabase = Supabase.instance.client;

  AuthService() {
    _initializeAuth();
  }

  app_auth.AuthState get authState => _authState;
  bool get isLoggedIn => _authState.isLoggedIn;
  bool get isLoading => _isLoading;
  app_auth.User? get currentUser => _authState.user;

  // Initialize auth state from Supabase session
  Future<void> _initializeAuth() async {
    final session = _supabase.auth.currentSession;
    if (session != null) {
      await _loadUserProfile(session.user);
    }

    // Listen to auth state changes
    _supabase.auth.onAuthStateChange.listen((data) async {
      final AuthChangeEvent event = data.event;
      final Session? session = data.session;

      if (event == AuthChangeEvent.signedIn && session != null) {
        await _loadUserProfile(session.user);
      } else if (event == AuthChangeEvent.signedOut) {
        _authState = app_auth.AuthState();
        notifyListeners();
      }
    });
  }

  // Load user profile from Supabase
  Future<void> _loadUserProfile(User supabaseUser) async {
    try {
      // Try to get existing profile from profiles table
      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', supabaseUser.id)
          .maybeSingle();

      app_auth.User appUser;

      if (response != null) {
        appUser = app_auth.User(
          id: supabaseUser.id,
          name: response['name'] ?? supabaseUser.userMetadata?['name'] ?? 'User',
          email: supabaseUser.email ?? '',
          phoneNumber: response['phone_number'] ?? supabaseUser.userMetadata?['phone_number'] ?? '',
          profileImageUrl: response['profile_image_url'] ?? '',
          childrenIds: List<String>.from(response['children_ids'] ?? []),
          createdAt: DateTime.parse(response['created_at'] ?? DateTime.now().toIso8601String()),
          lastLogin: DateTime.now(),
        );
      } else {
        // Create profile if doesn't exist
        appUser = app_auth.User(
          id: supabaseUser.id,
          name: supabaseUser.userMetadata?['name'] ?? 'User',
          email: supabaseUser.email ?? '',
          phoneNumber: supabaseUser.userMetadata?['phone_number'] ?? '',
          profileImageUrl: '',
          childrenIds: [],
          createdAt: DateTime.now(),
          lastLogin: DateTime.now(),
        );

        // Insert profile into database
        await _supabase.from('profiles').upsert({
          'id': supabaseUser.id,
          'name': appUser.name,
          'email': appUser.email,
          'phone_number': appUser.phoneNumber,
          'profile_image_url': appUser.profileImageUrl,
          'children_ids': appUser.childrenIds,
          'created_at': appUser.createdAt.toIso8601String(),
        });
      }

      _authState = app_auth.AuthState(
        isLoading: false,
        user: appUser,
        error: null,
        isLoggedIn: true,
      );
      notifyListeners();
    } catch (e) {
      // If profiles table doesn't exist, still allow login with basic info
      final appUser = app_auth.User(
        id: supabaseUser.id,
        name: supabaseUser.userMetadata?['name'] ?? 'User',
        email: supabaseUser.email ?? '',
        phoneNumber: supabaseUser.userMetadata?['phone_number'] ?? '',
        profileImageUrl: '',
        childrenIds: [],
        createdAt: DateTime.now(),
        lastLogin: DateTime.now(),
      );

      _authState = app_auth.AuthState(
        isLoading: false,
        user: appUser,
        error: null,
        isLoggedIn: true,
      );
      notifyListeners();
    }
  }

  // Login with Supabase
  Future<Map<String, dynamic>> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        await _loadUserProfile(response.user!);
        _isLoading = false;
        notifyListeners();
        return {'success': true};
      } else {
        _isLoading = false;
        notifyListeners();
        return {'success': false, 'error': 'Login gagal'};
      }
    } on AuthException catch (e) {
      _isLoading = false;
      notifyListeners();
      
      String errorMessage;
      switch (e.message) {
        case 'Invalid login credentials':
          errorMessage = 'Email atau password salah';
          break;
        case 'Email not confirmed':
          errorMessage = 'Email belum dikonfirmasi. Cek inbox email Anda';
          break;
        case 'User not found':
          errorMessage = 'Email tidak terdaftar';
          break;
        default:
          errorMessage = e.message;
      }
      
      return {'success': false, 'error': errorMessage};
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return {'success': false, 'error': 'Terjadi kesalahan: ${e.toString()}'};
    }
  }

  // Register with Supabase
  Future<bool> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    _authState = _authState.copyWith(isLoading: true, error: null);
    notifyListeners();

    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'name': name,
          'phone_number': phoneNumber,
        },
      );

      if (response.user != null) {
        // Create profile in profiles table
        try {
          await _supabase.from('profiles').upsert({
            'id': response.user!.id,
            'name': name,
            'email': email,
            'phone_number': phoneNumber,
            'profile_image_url': '',
            'children_ids': [],
            'created_at': DateTime.now().toIso8601String(),
          });
        } catch (e) {
          // Profile table might not exist, continue anyway
          debugPrint('Profile creation error: $e');
        }

        _authState = _authState.copyWith(isLoading: false);
        notifyListeners();
        return true;
      } else {
        _authState = _authState.copyWith(
          isLoading: false,
          error: 'Registrasi gagal',
        );
        notifyListeners();
        return false;
      }
    } on AuthException catch (e) {
      String errorMessage;
      switch (e.message) {
        case 'User already registered':
          errorMessage = 'Email sudah terdaftar';
          break;
        case 'Password should be at least 6 characters':
          errorMessage = 'Password minimal 6 karakter';
          break;
        case 'Unable to validate email address: invalid format':
          errorMessage = 'Format email tidak valid';
          break;
        default:
          errorMessage = e.message;
      }
      
      _authState = _authState.copyWith(
        isLoading: false,
        error: errorMessage,
      );
      notifyListeners();
      return false;
    } catch (e) {
      _authState = _authState.copyWith(
        isLoading: false,
        error: 'Gagal mendaftar: ${e.toString()}',
      );
      notifyListeners();
      return false;
    }
  }

  // Logout from Supabase
  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      debugPrint('Logout error: $e');
    }
    
    _authState = app_auth.AuthState();
    notifyListeners();
  }

  // Update profile in Supabase
  Future<bool> updateProfile({
    required String name,
    required String phoneNumber,
  }) async {
    if (_authState.user == null) return false;

    _authState = _authState.copyWith(isLoading: true);
    notifyListeners();

    try {
      // Update in Supabase auth metadata
      await _supabase.auth.updateUser(
        UserAttributes(
          data: {
            'name': name,
            'phone_number': phoneNumber,
          },
        ),
      );

      // Update in profiles table
      try {
        await _supabase.from('profiles').upsert({
          'id': _authState.user!.id,
          'name': name,
          'phone_number': phoneNumber,
          'email': _authState.user!.email,
        });
      } catch (e) {
        debugPrint('Profile update error: $e');
      }

      final updatedUser = _authState.user!.copyWith(
        name: name,
        phoneNumber: phoneNumber,
      );

      _authState = _authState.copyWith(
        isLoading: false,
        user: updatedUser,
      );
      notifyListeners();

      return true;
    } catch (e) {
      _authState = _authState.copyWith(
        isLoading: false,
        error: 'Gagal update profil: ${e.toString()}',
      );
      notifyListeners();
      return false;
    }
  }

  // Reset password
  Future<Map<String, dynamic>> resetPassword(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
      return {
        'success': true,
        'message': 'Link reset password telah dikirim ke email Anda'
      };
    } on AuthException catch (e) {
      return {'success': false, 'error': e.message};
    } catch (e) {
      return {'success': false, 'error': 'Gagal mengirim reset password'};
    }
  }

  void clearError() {
    _authState = _authState.copyWith(error: null);
    notifyListeners();
  }
}
