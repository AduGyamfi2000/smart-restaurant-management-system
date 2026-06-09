import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/session_controller.dart';
import '../../providers/settings_controller.dart';
import '../l10n/app_localizations.dart';

/// App-bar actions shared by every dashboard: theme toggle, language picker and
/// a profile menu with sign-out.
class UserMenuActions extends ConsumerWidget {
  const UserMenuActions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsControllerProvider);
    final user = ref.watch(currentUserProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        IconButton(
          tooltip: 'Toggle theme',
          icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          onPressed: () =>
              ref.read(settingsControllerProvider.notifier).toggleTheme(),
        ),
        PopupMenuButton<Locale>(
          tooltip: 'Language',
          icon: const Icon(Icons.translate),
          initialValue: settings.locale,
          onSelected: (locale) =>
              ref.read(settingsControllerProvider.notifier).setLocale(locale),
          itemBuilder: (context) => [
            for (final locale in AppLocalizations.supportedLocales)
              PopupMenuItem(
                value: locale,
                child: Text(
                  AppLocalizations.languageNames[locale.languageCode] ??
                      locale.languageCode,
                ),
              ),
          ],
        ),
        PopupMenuButton<String>(
          tooltip: user?.name ?? 'Account',
          icon: const Icon(Icons.account_circle_outlined),
          onSelected: (value) {
            if (value == 'logout') {
              ref.read(sessionControllerProvider.notifier).signOut();
            }
          },
          itemBuilder: (context) => [
            if (user != null)
              PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name),
                    Text(
                      user.role.label,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            PopupMenuItem(
              value: 'logout',
              child: Row(
                children: [
                  const Icon(Icons.logout, size: 18),
                  const SizedBox(width: 8),
                  Text(l10n.logout),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
