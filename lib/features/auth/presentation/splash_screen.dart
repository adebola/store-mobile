import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:store_mobile/core/theme/design_tokens.dart';

/// Cold-chain branded splash. Renders while the session controller hydrates
/// from secure storage; redirect logic in router.dart routes away once the
/// session resolves.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTokens.deepNavy),
        child: Stack(
          children: [
            const _FrostHalo(),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _LogoBadge()
                      .animate()
                      .scale(
                        begin: const Offset(0.7, 0.7),
                        end: const Offset(1, 1),
                        duration: 700.ms,
                        curve: Curves.easeOutBack,
                      )
                      .fadeIn(duration: 500.ms),
                  const SizedBox(height: AppTokens.space24),
                  Text(
                    'IcePlanet',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: AppTokens.textOnDark),
                  ).animate().fadeIn(delay: 250.ms, duration: 500.ms),
                  const SizedBox(height: AppTokens.space8),
                  Text(
                    'Cold Store · Delivered Fresh',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppTokens.accentIce,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w500,
                        ),
                  )
                      .animate()
                      .fadeIn(delay: 450.ms, duration: 500.ms)
                      .slideY(begin: 0.2, end: 0, delay: 450.ms),
                ],
              ),
            ),
            const Positioned(
              bottom: AppTokens.space40,
              left: 0,
              right: 0,
              child: _ProgressDot(),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 124,
      height: 124,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1FA2FF), Color(0xFF0B5FFF)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppTokens.primary.withValues(alpha: 0.45),
            blurRadius: 36,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.space24),
        child: Image.asset(
          'assets/images/logo.png',
          fit: BoxFit.contain,
          color: AppTokens.textOnDark,
          colorBlendMode: BlendMode.srcIn,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.ac_unit,
            color: AppTokens.textOnDark,
            size: 48,
          ),
        ),
      ),
    );
  }
}

class _FrostHalo extends StatelessWidget {
  const _FrostHalo();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: -120,
              left: -80,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTokens.accentIce.withValues(alpha: 0.10),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                    begin: const Offset(0.85, 0.85),
                    end: const Offset(1.05, 1.05),
                    duration: 4.seconds,
                    curve: Curves.easeInOut,
                  ),
            ),
            Positioned(
              bottom: -160,
              right: -60,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTokens.accentMint.withValues(alpha: 0.08),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.15, 1.15),
                    duration: 5.seconds,
                    curve: Curves.easeInOut,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressDot extends StatelessWidget {
  const _ProgressDot();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 6,
      child: Center(
        child: SizedBox(
          width: 36,
          child: LinearProgressIndicator(
            backgroundColor: AppTokens.darkOutline.withValues(alpha: 0.4),
            valueColor: const AlwaysStoppedAnimation(AppTokens.accentMint),
            minHeight: 3,
          ),
        ),
      ),
    );
  }
}
