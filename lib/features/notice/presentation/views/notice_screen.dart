import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';
import 'package:notice_101/core/utils/notices_snackbar.dart';
import 'package:notice_101/core/utils/relative_time.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notice_filter_notifier.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notice_filter_state.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notices_notifier.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notices_state.dart';
import 'package:notice_101/features/notice/presentation/widgets/empty_notices.dart';
import 'package:notice_101/features/notice/presentation/widgets/error_loading_notices.dart';
import 'package:notice_101/features/notice/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notice/presentation/widgets/notice_filter_chip.dart';
import 'package:notice_101/features/settings/domain/entities/app_settings.dart';
import 'package:notice_101/features/settings/presentation/state_manager/settings_notifier.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesProvider);
    final notifier = ref.read(noticesProvider.notifier);
    final settings = ref.read(settingsProvider.notifier);

    final hasUnread = switch (state) {
      NoticesLoaded(:final notices) ||
      MoreNoticesLoading(:final notices) => notices.any((n) => !n.isRead),
      _ => false,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.notices_title.tr(),
          style: context.textStyles.headlineSmall,
        ),
        actions: [
          Switch.adaptive(
            value: context.theme.brightness == Brightness.dark,
            onChanged: (value) => _saveSetting(
              context,
              settings.setThemeMode(value ? ThemeMode.dark : ThemeMode.light),
            ),
          ),
          PopupMenuButton(
            icon: Icon(Icons.bug_report, color: context.colors.onSurface),
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  value: 'failNextLoad',
                  enabled: true,
                  child: Text(LocaleKeys.debug_failNextLoad.tr()),
                ),
                PopupMenuItem(
                  value: 'failNextSave',
                  enabled: true,
                  child: Text(LocaleKeys.debug_failNextSave.tr()),
                ),
              ];
            },
            onSelected: (value) {
              if (value == 'failNextLoad') {
                ref.read(noticesProvider.notifier).setFailNextLoad(true);
              } else if (value == 'failNextSave') {
                ref.read(noticesProvider.notifier).setFailNextSave(true);
              }
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  value: 'markAllRead',
                  enabled: hasUnread,
                  child: Text(LocaleKeys.notices_markAllRead.tr()),
                ),
                PopupMenuItem(
                  value: 'toggleLocale',
                  enabled: true,
                  child: Text(
                    context.locale == englishLocale
                        ? LocaleKeys.language_bengali.tr()
                        : LocaleKeys.language_english.tr(),
                  ),
                ),
              ];
            },
            onSelected: (value) {
              if (value == 'markAllRead') {
                _markAllAsRead(context, ref);
              } else if (value == 'toggleLocale') {
                _saveSetting(context, settings.toggleLocale(context.locale));
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.spacing.lg),
          child: RefreshIndicator(
            onRefresh: () => _refresh(context, ref),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: switch (state) {
                NoticesInitial() || NoticesLoading() => [
                  const SliverToBoxAdapter(child: _SkeletonList()),
                ],
                NoticesError() => [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ErrorLoadingNotices(
                      onRetry: () => notifier.loadNotices(),
                    ),
                  ),
                ],
                NoticesLoaded(:final notices) ||
                MoreNoticesLoading(
                  :final notices,
                ) => _loadedSlivers(context, ref, notices),
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveSetting(BuildContext context, Future<bool> update) async {
    try {
      if (await update) return;
    } on Exception {
      // Show the same feedback for a rejected write and a platform error.
    }
    if (context.mounted) {
      NoticesSnackbar.showSnackbar(
        context,
        LocaleKeys.common_settingsSaveFailed.tr(),
      );
    }
  }

  List<Widget> _loadedSlivers(
    BuildContext context,
    WidgetRef ref,
    List<Notice> notices,
  ) {
    final filterState = ref.watch(noticeFilterProvider);
    final visible = filterState.apply(notices);
    final languageCode = context.locale.languageCode;
    final unreadCount = notices.where((n) => !n.isRead).length;

    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(bottom: context.spacing.lg),
          child: _FilterChips(
            selected: filterState.filter,
            unreadBadge: unreadCount > 0
                ? NumberFormat.decimalPattern(languageCode).format(unreadCount)
                : null,
            onSelected: ref.read(noticeFilterProvider.notifier).select,
          ),
        ),
      ),
      if (visible.isEmpty)
        SliverFillRemaining(
          hasScrollBody: false,
          // Nothing unread is good news, so say so. Any other empty list is
          // the plain "No notices yet" view.
          child:
              filterState.filter == NoticeListFilter.unread &&
                  notices.isNotEmpty
              ? EmptyNotices(
                  icon: Icons.done_all,
                  title: LocaleKeys.notices_caughtUp_title.tr(),
                  message: LocaleKeys.notices_caughtUp_message.tr(),
                )
              : const EmptyNotices(),
        )
      else
        SliverList.separated(
          itemCount: visible.length,
          separatorBuilder: (_, _) => SizedBox(height: context.spacing.sm),
          itemBuilder: (context, index) {
            final notice = visible[index];
            return NoticeCard(
              key: ValueKey(notice.id),
              category: notice.category.name,
              title: notice.titleFor(languageCode),
              subtitle:
                  '${formatRelativeTime(notice.publishedAt, languageCode: languageCode)}'
                  ' · ${_categoryLabel(notice.category)}',
              status: LocaleKeys.notices_status_new.tr(),
              details: notice.bodyFor(languageCode),
              isRead: notice.isRead,
              onOpened: () => _open(context, ref, notice.id),
            );
          },
        ),
    ];
  }

  static String _categoryLabel(NoticeCategory category) => switch (category) {
    NoticeCategory.exams => LocaleKeys.notices_category_exams.tr(),
    NoticeCategory.classes => LocaleKeys.notices_category_classes.tr(),
    NoticeCategory.general => LocaleKeys.notices_category_general.tr(),
  };

  /// A card was opened: keep it in the Unread list, then mark it read.
  void _open(BuildContext context, WidgetRef ref, String noticeId) {
    ref.read(noticeFilterProvider.notifier).markOpened(noticeId);
    _markAsRead(context, ref, noticeId);
  }

  Future<void> _markAsRead(
    BuildContext context,
    WidgetRef ref,
    String noticeId,
  ) async {
    final saved = await ref.read(noticesProvider.notifier).markAsRead(noticeId);
    if (saved || !context.mounted) return;
    NoticesSnackbar.showSnackbar(
      context,
      LocaleKeys.notices_snackbar_markReadFailed.tr(),
      onRetry: () => _markAsRead(context, ref, noticeId),
    );
  }

  Future<void> _markAllAsRead(BuildContext context, WidgetRef ref) async {
    final saved = await ref.read(noticesProvider.notifier).markAllAsRead();
    if (saved || !context.mounted) return;
    NoticesSnackbar.showSnackbar(
      context,
      LocaleKeys.notices_snackbar_markAllFailed.tr(),
      onRetry: () => _markAllAsRead(context, ref),
    );
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    if (ref.read(noticesProvider) is NoticesLoading) return;
    final refreshed = await ref.read(noticesProvider.notifier).refresh();
    if (refreshed || !context.mounted) return;
    NoticesSnackbar.showSnackbar(
      context,
      LocaleKeys.notices_snackbar_refreshFailed.tr(),
      onRetry: () => _refresh(context, ref),
    );
  }
}

class _FilterChips extends StatelessWidget {
  final NoticeListFilter selected;
  final String? unreadBadge;
  final ValueChanged<NoticeListFilter> onSelected;

  const _FilterChips({
    required this.selected,
    required this.unreadBadge,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    String label(NoticeListFilter filter) => switch (filter) {
      NoticeListFilter.all => LocaleKeys.notices_filter_all.tr(),
      NoticeListFilter.unread => LocaleKeys.notices_filter_unread.tr(),
      NoticeListFilter.exams => LocaleKeys.notices_filter_exams.tr(),
      NoticeListFilter.classes => LocaleKeys.notices_filter_classes.tr(),
    };

    return Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        for (final filter in NoticeListFilter.values)
          NoticeFilterChip(
            label: label(filter),
            selected: filter == selected,
            badge: filter == NoticeListFilter.unread ? unreadBadge : null,
            onSelected: () => onSelected(filter),
          ),
      ],
    );
  }
}

/// Placeholder cards for the loading state. Skeletonizer draws bones over the
/// text, so these strings are never readable.
class _SkeletonList extends StatelessWidget {
  const _SkeletonList();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Column(
        children: [
          for (var i = 0; i < 6; i++)
            Padding(
              padding: EdgeInsets.only(bottom: context.spacing.sm),
              child: const NoticeCard(
                category: 'general',
                title: 'Placeholder notice title',
                subtitle: 'Placeholder time and category',
                status: 'New',
                details: 'Placeholder details',
                isRead: false,
              ),
            ),
        ],
      ),
    );
  }
}
