class ValidatorUtil {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email required';
    final regex = RegExp(r'^[\w-]+@([\w-]+\.)+[\w]{2,4}$');
    return regex.hasMatch(value) ? null : 'Invalid email';
  }

  static String? validatePassword(String? value) {
    if (value == null || value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }
}
