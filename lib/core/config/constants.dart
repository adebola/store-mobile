class K {
  const K._();

  static const Duration networkTimeout = Duration(seconds: 30);
  static const Duration shortDebounce = Duration(milliseconds: 300);
  static const Duration longDebounce = Duration(milliseconds: 600);

  static const int productPageSize = 20;
  static const int orderPageSize = 20;

  // Storage keys
  static const String accessTokenKey = 'auth.access_token';
  static const String refreshTokenKey = 'auth.refresh_token';
  static const String userIdKey = 'auth.user_id';
  static const String cartStorageKey = 'cart.items';
  static const String onboardingDoneKey = 'app.onboarding_done';
}
