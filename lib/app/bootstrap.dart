import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:store_mobile/app/app.dart';
import 'package:store_mobile/core/api/api_client.dart';
import 'package:store_mobile/core/config/flavor.dart';

final appLogger = Logger(
  printer: PrettyPrinter(methodCount: 0, dateTimeFormat: DateTimeFormat.none),
);

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final config = AppConfig.fromEnvironment();

  FlutterError.onError = (details) {
    if (kDebugMode) {
      FlutterError.presentError(details);
    } else {
      appLogger.e(
        'FlutterError',
        error: details.exception,
        stackTrace: details.stack,
      );
    }
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    appLogger.e('Uncaught', error: error, stackTrace: stack);
    return true;
  };

  runApp(
    ProviderScope(
      overrides: [
        appConfigProvider.overrideWithValue(config),
      ],
      child: const IcePlanetApp(),
    ),
  );
}
