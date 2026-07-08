import 'package:firebase_auth/firebase_auth.dart';
import 'package:tradding_app/data/model/user.dart';
import 'package:tradding_app/services/auth_service.dart';
import 'package:tradding_app/services/share_ref_service.dart';

class AuthRepository {
  final AuthService _service;
  final SharedPrefService _pref;

  AuthRepository({required this._service, required this._pref});

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await _service.login(email: email, password: password);

    final user = credential.user;

    if (user == null) {
      throw Exception("Login failed");
    }

    return UserModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );
  }

  Future<UserModel> register({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final credential = await _service.register(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw Exception("Register failed");
    }

    await user.updateDisplayName(displayName);

    await user.reload();

    final current = _service.currentUser!;

    return UserModel(
      uid: current.uid,
      email: current.email,
      displayName: current.displayName,
    );
  }

  Future<void> logout() {
    return _service.logout();
  }

  UserModel? getCurrentUser() {
    final user = _service.currentUser;

    if (user == null) return null;

    return UserModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );
  }

  Future<void> saveRememberMe(bool value) {
    return _pref.saveRememberMe(value);
  }

  Future<bool> loadRememberMe() {
    return _pref.loadRememberMe();
  }
}
