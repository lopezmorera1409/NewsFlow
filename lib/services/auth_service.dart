/// Minimal session for the demo login flow (no backend).
/// Suitable for a university prototype; replace with Firebase/Supabase for production.
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  bool _loggedIn = false;

  bool get isLoggedIn => _loggedIn;

  /// Non-empty email and password; no real authentication.
  String? validate(String email, String password) {
    if (email.trim().isEmpty) {
      return 'Please enter your email.';
    }
    if (password.trim().isEmpty) {
      return 'Please enter your password.';
    }
    return null;
  }

  bool login(String email, String password) {
    final err = validate(email, password);
    if (err != null) return false;
    _loggedIn = true;
    return true;
  }

  void logout() {
    _loggedIn = false;
  }
}
