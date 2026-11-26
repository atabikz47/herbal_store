import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';
import '../services/store_api.dart';

/// Who is signed in, and their saved profile.
///
/// Note: this app is for customers only. Store management lives in the
/// separate from the customer app and protected by database roles.
class SessionController extends ChangeNotifier {
  SessionController(this._api) {
    _userId = _api.currentUserId;
    _subscription = _api.authUserChanges.listen(_onAuthChanged);
    if (_userId != null) refreshProfile();
  }

  final StoreApi _api;
  late final StreamSubscription<String?> _subscription;

  String? _userId;
  UserProfile? _profile;
  bool _isLoadingProfile = false;

  String? get userId => _userId;
  bool get isSignedIn => _userId != null;
  String? get email => _api.currentUserEmail;
  UserProfile? get profile => _profile;
  bool get isLoadingProfile => _isLoadingProfile;

  String get displayName {
    final name = _profile?.fullName.trim() ?? '';
    if (name.isNotEmpty) return name;
    final mail = email ?? '';
    return mail.contains('@') ? mail.split('@').first : 'Herbify customer';
  }

  void _onAuthChanged(String? userId) {
    if (userId == _userId) return;
    _userId = userId;
    _profile = null;
    notifyListeners();
    if (userId != null) refreshProfile();
  }

  Future<void> refreshProfile() async {
    final id = _userId;
    if (id == null) return;
    _isLoadingProfile = true;
    notifyListeners();
    try {
      final profile = await _api.fetchProfile(id);
      if (_userId == id) _profile = profile ?? UserProfile(id: id);
    } on StoreException {
      if (_userId == id) _profile ??= UserProfile(id: id);
    } finally {
      _isLoadingProfile = false;
      notifyListeners();
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    await _api.signIn(email: email, password: password);
    _onAuthChanged(_api.currentUserId);
  }

  /// Returns true if signed in immediately, false if e-mail confirmation is
  /// required first.
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) async {
    final signedIn = await _api.signUp(
      email: email,
      password: password,
      fullName: fullName,
      phone: phone,
    );
    if (signedIn) _onAuthChanged(_api.currentUserId);
    return signedIn;
  }

  /// Opens Google's account chooser. The signed-in state arrives through the
  /// auth stream (after a redirect on web / a deep link on Android).
  Future<void> signInWithGoogle() => _api.signInWithGoogle();

  Future<void> sendPasswordReset(String email) =>
      _api.sendPasswordReset(email);

  Future<void> signOut() async {
    await _api.signOut();
    _onAuthChanged(null);
  }

  Future<void> saveProfile(UserProfile profile) async {
    await _api.updateProfile(profile);
    _profile = profile;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
