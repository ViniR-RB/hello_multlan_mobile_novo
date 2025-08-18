class AppException implements Exception {
  final String code;
  final String? message;
  final StackTrace? stackTrace;

  AppException(this.code, [this.stackTrace, this.message]);
}
