/// Custom exception class to handle various Firebase Authentication errors.
class AppFirebaseAuthException implements Exception {
  final String code;

  AppFirebaseAuthException(this.code);

  String get message {
    switch (code) {
      case 'email-already-in-use':
        return 'The email address is already registered. Please use a different email.';
      case 'invalid-email':
        return 'The email address provided is invalid. Please enter a valid email.';
      case 'weak-password':
        return 'The password is too weak. Please choose a stronger password.';
      case 'user-disabled':
        return 'This user account has been disabled. Please contact support for assistance.';
      case 'user-not-found':
        return 'Invalid login details. User not found.';
      case 'wrong-password':
        return 'Incorrect password. Please check your password and try again.';
      case 'invalid-verification-code':
        return 'Invalid verification code. Please enter a valid code.';
      case 'invalid-verification-id':
        return 'Invalid verification ID. Please request a new verification code.';
      case 'quota-exceeded':
        return 'Quota exceeded. Please try again later.';
      case 'operation-not-allowed':
        return 'This operation is not allowed. Contact support for assistance.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';
      case 'invalid-credential':
        return 'The verification credential is invalid or expired. Please try again.';
      case 'session-expired':
        return 'The SMS code has expired. Please tap Resend OTP.';
      case 'channel-error':
        return 'Verification session was not initialized. Please tap Resend OTP.';
      case 'app-not-authorized':
        return 'This app is not authorized for Firebase Phone Auth. Check SHA-1/SHA-256 and google-services.json.';
      case 'billing-not-enabled':
        return 'Real SMS requires Firebase Blaze plan. Use a Test Phone Number in Firebase Console.';
      default:
        return 'Authentication error ($code). Please try again.';
    }
  }
}
