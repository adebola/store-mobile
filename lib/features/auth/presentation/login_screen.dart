import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:store_mobile/app/router.dart';
import 'package:store_mobile/core/auth/session_controller.dart';
import 'package:store_mobile/core/auth/token_storage.dart';
import 'package:store_mobile/core/theme/design_tokens.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.space24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppTokens.space40),
              Text(
                'Welcome back',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: AppTokens.space8),
              Text(
                'Sign in to continue shopping',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppTokens.space40),
              const TextField(
                decoration: InputDecoration(hintText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: AppTokens.space16),
              const TextField(
                decoration: InputDecoration(hintText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: AppTokens.space24),
              FilledButton(
                onPressed: () async {
                  // Phase 1 will replace this with the real auth call.
                  // For now, set a placeholder session so the router
                  // advances to /home and the shell is exercisable.
                  await ref.read(sessionControllerProvider.notifier).setTokens(
                        const TokenPair(
                          accessToken: 'dev-placeholder',
                          refreshToken: 'dev-placeholder',
                        ),
                      );
                },
                child: const Text('Sign in'),
              ),
              const SizedBox(height: AppTokens.space16),
              TextButton(
                onPressed: () => context.go(AppRoute.forgotPassword),
                child: const Text('Forgot password?'),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  TextButton(
                    onPressed: () => context.go(AppRoute.signup),
                    child: const Text('Create one'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
