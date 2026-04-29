import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:store_mobile/core/api/api_client.dart';
import 'package:store_mobile/core/auth/token_storage.dart';

/// Authentication state — used by the router redirect and by UI guards.
sealed class SessionState {
  const SessionState();
}

class SessionUnknown extends SessionState {
  const SessionUnknown();
}

class SessionAuthenticated extends SessionState {
  const SessionAuthenticated(this.tokens);
  final TokenPair tokens;
}

class SessionUnauthenticated extends SessionState {
  const SessionUnauthenticated();
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    // React to auth-loss signals from the API client.
    ref.listen<int>(authLostProvider, (prev, next) {
      if (next > (prev ?? 0)) {
        state = const SessionUnauthenticated();
      }
    });
    // Kick off async hydration.
    Future<void>.microtask(_hydrate);
    return const SessionUnknown();
  }

  Future<void> _hydrate() async {
    final storage = ref.read(tokenStorageProvider);
    final tokens = await storage.read();
    state = tokens == null
        ? const SessionUnauthenticated()
        : SessionAuthenticated(tokens);
  }

  Future<void> setTokens(TokenPair tokens) async {
    final storage = ref.read(tokenStorageProvider);
    await storage.write(tokens);
    state = SessionAuthenticated(tokens);
  }

  Future<void> signOut() async {
    final storage = ref.read(tokenStorageProvider);
    await storage.clear();
    state = const SessionUnauthenticated();
  }
}

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);
