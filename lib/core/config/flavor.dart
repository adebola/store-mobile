enum Flavor { dev, staging, prod }

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.socketUrl,
    required this.appName,
  });

  factory AppConfig.fromEnvironment() {
    const flavorName = String.fromEnvironment('FLAVOR', defaultValue: 'dev');
    const apiBaseUrl = String.fromEnvironment('API_BASE_URL');
    const socketUrl = String.fromEnvironment('SOCKET_URL');

    if (apiBaseUrl.isEmpty) {
      throw StateError(
        'API_BASE_URL is not defined. Run with '
        '--dart-define-from-file=env/<flavor>.json',
      );
    }

    final flavor = Flavor.values.firstWhere(
      (f) => f.name == flavorName,
      orElse: () => Flavor.dev,
    );

    return AppConfig(
      flavor: flavor,
      apiBaseUrl: apiBaseUrl,
      socketUrl: socketUrl.isEmpty ? apiBaseUrl : socketUrl,
      appName: switch (flavor) {
        Flavor.dev => 'IcePlanet Dev',
        Flavor.staging => 'IcePlanet Staging',
        Flavor.prod => 'IcePlanet',
      },
    );
  }

  final Flavor flavor;
  final String apiBaseUrl;
  final String socketUrl;
  final String appName;

  bool get isDev => flavor == Flavor.dev;
  bool get isStaging => flavor == Flavor.staging;
  bool get isProd => flavor == Flavor.prod;
}
