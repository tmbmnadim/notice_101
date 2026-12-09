import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/routes/app_routes.dart';
import 'package:notice_101/core/theme/app_theme.dart';

class NoticeApp extends StatelessWidget {
  const NoticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;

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
      themeMode: ThemeMode.system,
    );
  }
}
