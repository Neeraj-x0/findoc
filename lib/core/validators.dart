class Validators {
  static final _emailRegExp = RegExp(
    r"^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}",
    caseSensitive: false,
  );
  static final _passwordRegExp = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*])[A-Za-z\d!@#\$%\^&\*]{8,}$',
  );

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email required';
    if (!_emailRegExp.hasMatch(value.trim())) return 'Invalid email';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (!_passwordRegExp.hasMatch(value)) {
      return 'Min 8, upper, lower, number, special';
    }
    return null;
  }
}
