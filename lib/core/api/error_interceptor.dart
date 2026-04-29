import 'package:dio/dio.dart';
import 'package:store_mobile/core/api/app_failure.dart';

/// Maps Dio errors into typed [AppFailure]s on the response handler chain,
/// so callers can `try { ... } on AppFailure catch (f)` everywhere.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final failure = _map(err);
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: failure,
        stackTrace: err.stackTrace,
        message: failure.message,
      ),
    );
  }

  AppFailure _map(DioException err) {
    final response = err.response;
    final data = response?.data;
    final serverMessage = _readMessage(data);

    return switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        const TimeoutFailure(),
      DioExceptionType.connectionError => const NetworkFailure(),
      DioExceptionType.badCertificate =>
        ServerFailure(serverMessage ?? 'TLS error'),
      DioExceptionType.cancel =>
        UnknownFailure(serverMessage ?? 'Request cancelled.'),
      DioExceptionType.unknown => err.error is AppFailure
          ? err.error! as AppFailure
          : const UnknownFailure(),
      DioExceptionType.badResponse => switch (response?.statusCode) {
          400 => ValidationFailure(
              serverMessage ?? 'Invalid request.',
              fieldErrors: _readFieldErrors(data),
            ),
          401 || 403 => AuthFailure(
              serverMessage ??
                  'Your session has expired. Please sign in again.',
            ),
          404 => NotFoundFailure(serverMessage ?? 'Not found.'),
          409 => ConflictFailure(serverMessage ?? 'Conflict.'),
          final int s when s >= 500 =>
            ServerFailure(serverMessage ?? 'Server error.', s),
          _ => ServerFailure(
              serverMessage ?? 'Unexpected response.',
              response?.statusCode,
            ),
        },
    };
  }

  String? _readMessage(Object? data) {
    if (data is Map<String, dynamic>) {
      final m = data['message'];
      if (m is String && m.isNotEmpty) return m;
      final e = data['error'];
      if (e is String && e.isNotEmpty) return e;
    }
    return null;
  }

  Map<String, String> _readFieldErrors(Object? data) {
    if (data is Map<String, dynamic>) {
      final errors = data['errors'];
      if (errors is Map<String, dynamic>) {
        return errors.map((k, v) => MapEntry(k, v.toString()));
      }
    }
    return const {};
  }
}
