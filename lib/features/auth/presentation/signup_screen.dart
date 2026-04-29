import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:store_mobile/app/router.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: Center(
        child: TextButton(
          onPressed: () => context.go(AppRoute.login),
          child: const Text('Phase 1 will implement signup'),
        ),
      ),
    );
  }
}
