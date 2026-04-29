/// Sealed normalised failure for the whole app.
///
/// All API/repository errors flow through this. UI maps each branch to an
/// inline message or toast — never raw [Exception]s.
sealed class AppFailure implements Exception {
  const AppFailure(this.message);
  final String message;

  @override
  String toString() => message;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure([super.message = 'No network connection.']);
}

class TimeoutFailure extends AppFailure {
  const TimeoutFailure([super.message = 'The request took too long.']);
}

class AuthFailure extends AppFailure {
  const AuthFailure([
    super.message = 'Your session has expired. Please sign in again.',
  ]);
}

class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message, {this.fieldErrors = const {}});
  final Map<String, String> fieldErrors;
}

class NotFoundFailure extends AppFailure {
  const NotFoundFailure([super.message = 'Resource not found.']);
}

class ConflictFailure extends AppFailure {
  const ConflictFailure(super.message);
}

class ServerFailure extends AppFailure {
  const ServerFailure([
    super.message = 'Something went wrong on our end.',
    this.statusCode,
  ]);
  final int? statusCode;
}

class UnknownFailure extends AppFailure {
  const UnknownFailure([super.message = 'Unexpected error.']);
}
