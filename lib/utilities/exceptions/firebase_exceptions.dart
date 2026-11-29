/// Custom exception class to handle various Firebase-related errors.
class AppFirebaseException implements Exception {
  final String code;

  AppFirebaseException(this.code);

  String get message {
    switch (code) {
      case 'permission-denied':
        return 'You do not have permission to perform this action.';
      case 'unavailable':
        return 'The server is currently unavailable. Please try again later.';
      case 'not-found':
        return 'The requested document was not found.';
      case 'already-exists':
        return 'The document already exists.';
      case 'cancelled':
        return 'The operation was cancelled.';
      case 'deadline-exceeded':
        return 'The operation timed out. Please try again.';
      default:
        return 'A Firebase error occurred. Please try again.';
    }
  }
}
