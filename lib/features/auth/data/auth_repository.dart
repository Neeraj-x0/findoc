import 'dart:async';

class AuthRepository {
  Future<bool> login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 900));

    return true;
  }
}
