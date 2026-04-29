import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:store_mobile/app/router.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset password')),
      body: Center(
        child: TextButton(
          onPressed: () => context.go(AppRoute.login),
          child: const Text('Phase 1 will implement reset flow'),
        ),
      ),
    );
  }
}
