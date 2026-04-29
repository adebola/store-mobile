import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:store_mobile/app/router.dart';
import 'package:store_mobile/core/api/api_client.dart';
import 'package:store_mobile/core/theme/dark_theme.dart';
import 'package:store_mobile/core/theme/light_theme.dart';

class IcePlanetApp extends ConsumerWidget {
  const IcePlanetApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: config.appName,
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
