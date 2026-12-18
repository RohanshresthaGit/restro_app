import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:restro_app/l10n/app_localizations.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.search_off_rounded, size: 80),
                const SizedBox(height: 24),
                Text('404', style: Theme.of(context).textTheme.displayLarge),
                const SizedBox(height: 12),
                Text(
                  l10n.pageNotFound,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.pageNotFoundDescription,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: () {
                    context.go('/');
                  },
                  icon: const Icon(Icons.home_rounded),
                  label: Text(l10n.goHome),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/');
                    }
                  },
                  child: Text(l10n.goBack),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
