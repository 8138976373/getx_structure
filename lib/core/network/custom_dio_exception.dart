class CustomDioException implements Exception {
  final String message;
  final int? statusCode;

  CustomDioException({required this.message, this.statusCode});

  @override
  String toString() =>
      'CustomDioException: $message (Status code: $statusCode)';
}
