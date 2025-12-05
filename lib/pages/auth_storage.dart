class AuthStorage {
  static final Map<String, String> _users = {};

  //cek email 
  static bool isEmailRegistered(String email) {
    return _users.containsKey(email);
  }

  //menyimpan user baru
  static void register(String email, String password) {
    _users[email] = password;
  }

  //cek pw
  static bool checkPassword(String email, String pass) {
    if (!_users.containsKey(email)) return false;
    return _users[email] == pass;
  }
}
