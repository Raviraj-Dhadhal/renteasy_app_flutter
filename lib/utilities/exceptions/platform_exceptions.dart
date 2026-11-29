/// Custom exception class to handle platform-specific errors.
class AppPlatformException implements Exception {
  final String code;

  AppPlatformException(this.code);

  String get message {
    switch (code) {
      case 'network_error':
        return 'Network error. Please check your internet connection.';
      case 'sign_in_failed':
        return 'Sign-in failed. Please try again.';
      case 'sign_in_canceled':
        return 'Sign-in was cancelled.';
      default:
        return 'A platform error occurred. Please try again.';
    }
  }
}
