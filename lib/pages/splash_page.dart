import 'package:material_ui/material_ui.dart';

import 'package:bloc_state_management/pages/dashboard_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  static const _splashDuration = Duration(seconds: 3);

  void _goToDashboard(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: _splashDuration,
      onEnd: () => _goToDashboard(context),
      builder: (context, _, child) => child!,
      child: Scaffold(
        backgroundColor: colors.primary,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colors.onPrimary,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.school, size: 64, color: colors.primary),
              ),
              const SizedBox(height: 24),
              Text(
                'Bloc State Management',
                style: textTheme.headlineSmall?.copyWith(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Learn by building',
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.onPrimary.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: colors.onPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Loading...',
                style: textTheme.bodyMedium?.copyWith(color: colors.onPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
