import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tradding_app/data/model/user.dart';
import 'package:tradding_app/data/repository/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  AuthRepository repository;

  AuthProvider(this.repository);

  UserModel? _user;

  bool _rememberMe = false;

  UserModel? get user => _user;

  bool get rememberMe => _rememberMe;

  bool get isLoggedIn => _user != null;

  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  bool _isInitializing = false;

  bool get isInitializing => _isInitializing;

  Future<bool> login({required String email, required String password}) async {
    try {
      _user = await repository.login(email: email, password: password);

      _errorMessage = null;
      notifyListeners();

      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
      notifyListeners();

      return false;
    } catch (_) {
      _errorMessage = "Đăng nhập thất bại";
      notifyListeners();

      return false;
    }
  }

  Future<bool> register({
    required String displayName,
    required String email,
    required String password,
  }) async {
    try {
      _user = await repository.register(
        displayName: displayName,
        email: email,
        password: password,
      );

      _errorMessage = null;

      notifyListeners();

      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _errorMessage = "Đăng ký thất bại";

      notifyListeners();

      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> logout() async {
    await repository.logout();
    _user = null;

    notifyListeners();
  }

  void loadCurrentUser() {
    _user = repository.getCurrentUser();
    notifyListeners();
  }

  Future<void> loadRememberMe() async {
    _rememberMe = await repository.loadRememberMe();

    notifyListeners();
  }

  Future<void> setRememberMe(bool value) async {
    _rememberMe = value;

    await repository.saveRememberMe(value);

    notifyListeners();
  }

  Future<void> initialize() async {
    _isInitializing = true;
    notifyListeners();

    _rememberMe = await repository.loadRememberMe();
    debugPrint("Remember: $_rememberMe");

    if (!_rememberMe) {
      debugPrint("Logout because remember = false");

      await repository.logout();
      _user = null;
    } else {
      _user = repository.getCurrentUser();

      debugPrint("Current User: ${_user?.email}");
    }

    _isInitializing = false;
    notifyListeners();
  }
}
