import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/session_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthService? authService, SessionService? sessionService})
    : _authService = authService ?? AuthService(),
      _sessionService = sessionService ?? SessionService();

  final AuthService _authService;
  final SessionService _sessionService;
  bool _isLoading = false;
  String? _error;
  UserProfile? _profile;

  bool get isLoading => _isLoading;
  String? get error => _error;
  UserProfile? get profile => _profile;

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return _run(() async {
      await _authService.register(name: name, email: email, password: password);
      await _sessionService.setLoggedIn(true);
    });
  }

  Future<bool> login({required String email, required String password}) async {
    return _run(() async {
      await _authService.login(email: email, password: password);
      await _sessionService.setLoggedIn(true);
    });
  }

  Future<bool> sendPasswordReset(String email) =>
      _run(() => _authService.sendPasswordReset(email));

  Future<void> loadProfile() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _profile = await _authService.getProfile();
    } catch (error) {
      _error = _messageFor(error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({
    required String name,
    required String instagram,
  }) async {
    final success = await _run(
      () => _authService.updateProfile(name: name, instagram: instagram),
    );
    if (success) await loadProfile();
    return success;
  }

  Future<void> logout() async {
    await _authService.signOut();
    await _sessionService.clear();
    _profile = null;
    notifyListeners();
  }

  Future<bool> _run(Future<void> Function() action) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } catch (error) {
      _error = _messageFor(error);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  String _messageFor(Object error) {
    if (error is FirebaseAuthException) {
      return error.message ?? 'Authentication failed.';
    }
    return error.toString().replaceFirst('Exception: ', '');
  }
}
