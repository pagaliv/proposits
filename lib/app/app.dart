import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/app/router.dart';
import 'package:proposits/core/theme/app_theme.dart';
import 'package:proposits/l10n/generated/app_localizations.dart';

class PropositsApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      // Spanish first so unsupported system locales fall back to es, not ca.
      supportedLocales: const [Locale('es'), Locale('ca')],
      debugShowCheckedModeBanner: false,
    );
  }
}
