import 'dart:async';

import 'package:dio/dio.dart';
import 'package:store_mobile/core/api/app_failure.dart';
import 'package:store_mobile/core/auth/token_storage.dart';

/// Attaches the access token to outgoing requests, and on 401 attempts a
/// single-flight refresh before retrying the original request once.
///
/// On refresh failure, clears tokens and surfaces an [AuthFailure] so the
/// session controller can flip to the unauthenticated state and the router
/// can redirect to login.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.tokenStorage,
    required this.refreshDio,
    required this.onAuthLost,
  });

  /// Persistent token storage.
  final TokenStorage tokenStorage;

  /// A *separate* Dio instance with no auth interceptor — used only to call
  /// the refresh endpoint, so a refresh-time 401 doesn't recurse.
  final Dio refreshDio;

  /// Called when the refresh path fails terminally. UI/session uses this to
  /// log the user out and route to /login.
  final FutureOr<void> Function() onAuthLost;

  Future<void>? _ongoingRefresh;
  String? _ongoingNewAccessToken;

  static const _retriedKey = '__retried_after_refresh';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['skipAuth'] == true) {
      return handler.next(options);
    }
    final tokens = await tokenStorage.read();
    if (tokens != null) {
      options.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final response = err.response;
    final isUnauthorized =
        response?.statusCode == 401 || response?.statusCode == 403;
    final alreadyRetried = err.requestOptions.extra[_retriedKey] == true;
    if (!isUnauthorized || alreadyRetried) {
      return handler.next(err);
    }

    try {
      final newAccess = await _refresh();
      if (newAccess == null) {
        await tokenStorage.clear();
        await onAuthLost();
        return handler.next(err);
      }
      // Retry the original request once with the new token. We route
      // through refreshDio (no auth interceptor) so a second 401 can't
      // re-enter this interceptor's refresh loop.
      final req = err.requestOptions
        ..headers['Authorization'] = 'Bearer $newAccess'
        ..extra[_retriedKey] = true;
      final retried = await refreshDio.fetch<dynamic>(req);
      handler.resolve(retried);
    } on AppFailure {
      await tokenStorage.clear();
      await onAuthLost();
      handler.next(err);
    } on Object {
      await tokenStorage.clear();
      await onAuthLost();
      handler.next(err);
    }
  }

  /// Single-flight refresh: only one network call happens for concurrent 401s.
  Future<String?> _refresh() async {
    if (_ongoingRefresh != null) {
      await _ongoingRefresh;
      return _ongoingNewAccessToken;
    }
    final completer = Completer<void>();
    _ongoingRefresh = completer.future;
    _ongoingNewAccessToken = null;
    try {
      final tokens = await tokenStorage.read();
      if (tokens == null) return null;

      final response = await refreshDio.post<dynamic>(
        '/auth/refresh-token',
        data: {'refresh_token': tokens.refreshToken},
        options: Options(extra: const {'skipAuth': true}),
      );
      final data = response.data;
      if (data is! Map<String, dynamic>) return null;
      final access = data['access_token'] as String?;
      final refresh = (data['refresh_token'] as String?) ?? tokens.refreshToken;
      if (access == null) return null;
      await tokenStorage.write(
        TokenPair(accessToken: access, refreshToken: refresh),
      );
      _ongoingNewAccessToken = access;
      return access;
    } finally {
      completer.complete();
      _ongoingRefresh = null;
    }
  }
}
