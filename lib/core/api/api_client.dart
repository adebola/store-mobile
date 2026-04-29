import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:store_mobile/core/api/auth_interceptor.dart';
import 'package:store_mobile/core/api/error_interceptor.dart';
import 'package:store_mobile/core/auth/token_storage.dart';
import 'package:store_mobile/core/config/constants.dart';
import 'package:store_mobile/core/config/flavor.dart';

/// AppConfig provider — set via override in main_*.dart entry files.
final appConfigProvider = Provider<AppConfig>(
  (ref) => throw UnimplementedError('AppConfig must be overridden in main()'),
);

/// Notified when the auth interceptor terminally fails to refresh. The
/// session controller listens for this and flips to logged-out.
final authLostProvider = StateProvider<int>((_) => 0);

/// Bare Dio used only by the auth interceptor to call the refresh endpoint.
/// No auth interceptor here, so a 401 from /auth/refresh-token doesn't
/// recurse.
final _refreshDioProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  return Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: K.networkTimeout,
      receiveTimeout: K.networkTimeout,
      sendTimeout: K.networkTimeout,
      contentType: 'application/json',
      responseType: ResponseType.json,
    ),
  )..interceptors.add(ErrorInterceptor());
});

/// The application's authenticated Dio client.
final apiClientProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);
  final refreshDio = ref.watch(_refreshDioProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: K.networkTimeout,
      receiveTimeout: K.networkTimeout,
      sendTimeout: K.networkTimeout,
      contentType: 'application/json',
      responseType: ResponseType.json,
    ),
  );

  dio.interceptors.add(
    AuthInterceptor(
      tokenStorage: tokenStorage,
      refreshDio: refreshDio,
      onAuthLost: () async {
        ref.read(authLostProvider.notifier).state++;
      },
    ),
  );

  dio.interceptors.add(
    RetryInterceptor(
      dio: dio,
      retries: 2,
      retryDelays: const [
        Duration(milliseconds: 400),
        Duration(seconds: 1),
      ],
    ),
  );

  dio.interceptors.add(ErrorInterceptor());

  if (kDebugMode) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: false,
        requestBody: true,
        responseHeader: false,
        compact: true,
        maxWidth: 100,
      ),
    );
  }

  return dio;
});
