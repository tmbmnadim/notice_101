import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/routes/app_routes.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/settings/presentation/state_manager/settings_notifier.dart';

class NoticeApp extends ConsumerStatefulWidget {
  const NoticeApp({super.key});

  @override
  ConsumerState<NoticeApp> createState() => _NoticeAppState();
}

class _NoticeAppState extends ConsumerState<NoticeApp> {
  bool _applyingLocale = false;

  Future<void> _applySavedLocale() async {
    if (!mounted || _applyingLocale) return;
    _applyingLocale = true;
    try {
      while (true) {
        if (!mounted) return;
        final savedLocale = ref.read(settingsProvider).locale;
        if (savedLocale == null || savedLocale == context.locale) return;
        await context.setLocale(savedLocale);
      }
    } finally {
      _applyingLocale = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final settings = ref.watch(settingsProvider);
    if (settings.locale != null && settings.locale != locale) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _applySavedLocale());
    }

    return MaterialApp.router(
      onGenerateTitle: (_) => LocaleKeys.app_name.tr(),
      routerConfig: AppRoutes.router,
      // easy_localization's own delegates cover the app strings. The Material
      // delegates come from material_ui, whose MaterialLocalizations type is
      // not the one in flutter_localizations.
      localizationsDelegates: [
        ...GlobalMaterialLocalizations.delegates,
        ...context.localizationDelegates,
      ],
      supportedLocales: context.supportedLocales,
      locale: locale,
      theme: AppTheme.light(locale),
      darkTheme: AppTheme.dark(locale),
      themeMode: settings.themeMode,
    );
  }
}
