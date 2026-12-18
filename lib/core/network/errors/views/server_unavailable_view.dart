import 'package:flutter/material.dart';
import 'package:restro_app/l10n/app_localizations.dart';

class ServerUnavailableView extends StatelessWidget {
  const ServerUnavailableView({super.key, this.onRetry, this.statusCode});

  final VoidCallback? onRetry;
  final int? statusCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F2),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE87532).withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.cloud_off_rounded,
                      size: 56,
                      color: Color(0xFFE87532),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    l10n.serverUnavailable,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF252525),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.serverUnavailableDescription,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(height: 1.5, color: Colors.grey.shade600),
                  ),
                  if (statusCode != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      '${l10n.errorCode}: $statusCode',
                      style: Theme.of(context).textTheme.labelMedium
                          ?.copyWith(color: Colors.grey.shade500),
                    ),
                  ],
                  if (onRetry != null) ...[
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: FilledButton.icon(
                        onPressed: onRetry,
                        icon: const Icon(Icons.refresh_rounded),
                        label: Text(l10n.tryAgain),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFE87532),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
