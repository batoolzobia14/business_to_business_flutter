class AuthService {
  bool _isLoggedIn = false;

  Future<bool> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));

    if (email == "admin@gmail.com" && password == "1234") {
      _isLoggedIn = true;
      return true;
    }
    return false;
  }

  bool isLoggedIn() {
    return _isLoggedIn;
  }

  void logout() {
    _isLoggedIn = false;
  }
}