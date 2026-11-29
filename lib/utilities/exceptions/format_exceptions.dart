/// Custom exception class to handle format-related errors.
class AppFormatException implements Exception {
  final String message;

  const AppFormatException([
    this.message = 'An unexpected format error occurred. Please check your input.',
  ]);

  factory AppFormatException.fromMessage(String message) {
    return AppFormatException(message);
  }
}
