import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/constant/notice_icons_per_category.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';
import 'package:notice_101/core/utils/notices_snackbar.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';
import 'package:notice_101/features/notice/presentation/widgets/empty_notices.dart';
import 'package:notice_101/features/notice/presentation/widgets/error_loading_notices.dart';
import 'package:notice_101/features/notice/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notice/presentation/widgets/notice_filter_chip.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticeScreen extends StatelessWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewPadding = MediaQuery.viewPaddingOf(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.notices_title.tr(),
          style: context.textStyles.headlineSmall,
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              LocaleKeys.notices_markAllRead.tr(),
              style: context.textStyles.labelLarge!.copyWith(
                color: context.colors.primary,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.spacing.lg),
          child: RefreshIndicator(
            onRefresh: () async {
              NoticesSnackbar.showSnackbar(
                context,
                'Failed to refresh notices',
                onRetry: () {
                  // Retry logic here
                },
              );
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Builder(
                builder: (context) {
                  return EmptyNotices(viewPadding: viewPadding);
                  return ErrorLoadingNotices(viewPadding: viewPadding);
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: context.spacing.lg,
                    children: [
                      Wrap(
                        spacing: context.spacing.sm,
                        children: [
                          NoticeFilterChip(
                            label: LocaleKeys.notices_filter_all.tr(),
                            selected: true,
                            onSelected: null,
                          ),
                          NoticeFilterChip(
                            label: LocaleKeys.notices_filter_unread.tr(),
                            selected: false,
                            onSelected: () {},
                          ),
                          NoticeFilterChip(
                            label: LocaleKeys.notices_filter_exams.tr(),
                            selected: false,
                            onSelected: () {},
                          ),
                          NoticeFilterChip(
                            label: LocaleKeys.notices_filter_classes.tr(),
                            selected: false,
                            onSelected: () {},
                          ),
                        ],
                      ),
                      Skeletonizer(
                        enabled: true,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 10,
                          itemBuilder: (context, index) {
                            final category = NoticeCategory
                                .values[index % NoticeCategory.values.length];
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: context.spacing.xs,
                              ),
                              child: NoticeCard(
                                category: category.name,
                                title:
                                    'A very looooooong notice title that should be truncated',
                                subtitle:
                                    '1 day ago · Exams Teeeeeeeeeeeeeeeeeeeeeeeeeest',
                                status: 'New',
                                details: 'Notice 1 details',
                                isRead: index > 1,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
