class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => message;
}

class NoInternetException extends ApiException {
  NoInternetException()
      : super('No internet connection. Please check your network.');
}

class ApiTimeoutException extends ApiException {
  ApiTimeoutException() : super('The request timed out. Please try again.');
}

class BadRequestException extends ApiException {
  BadRequestException(String message) : super('Bad Request: $message');
}

class NotFoundException extends ApiException {
  NotFoundException(String message) : super('Not Found: $message');
}

class ServerErrorException extends ApiException {
  ServerErrorException(String message)
      : super('Server Error: $message');
}

class UnexpectedApiException extends ApiException {
  UnexpectedApiException(String message)
      : super('Unexpected Error: $message');
}
