class AuthService {
  static final Map<String, String> _users = {};

  static bool login(String email, String senha) {
    return _users[email] == senha;
  }

  static bool register(String email, String senha) {
    if (_users.containsKey(email)) {
      return false;
    }
    _users[email] = senha;
    return true;
  }
}
