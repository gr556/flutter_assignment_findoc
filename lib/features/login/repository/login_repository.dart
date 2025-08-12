class LoginRepository {
  Future<bool> login(String email, String password) async {
    // Simulate API call delay
    await Future.delayed(Duration(seconds: 2));

    // For now, any valid email/password passes
    return true;
  }
}

