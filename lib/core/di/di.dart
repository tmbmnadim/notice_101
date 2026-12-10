import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider;
import 'package:notice_101/core/network/dio_mock.dart' as mock;
import 'package:notice_101/core/network/logging_interceptor.dart';
import 'package:notice_101/features/notice/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notice/data/sources/notice_source.dart';
import 'package:notice_101/features/notice/data/sources/notices_local_source.dart';
import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notice/domain/usecases/get_notices_usecase.dart';
import 'package:notice_101/features/notice/domain/usecases/mark_all_notices_as_read_usecase.dart';
import 'package:notice_101/features/notice/domain/usecases/mark_notice_as_read_usecase.dart';
import 'package:notice_101/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:notice_101/features/settings/data/sources/local_settings_source.dart';
import 'package:notice_101/features/settings/domain/repositories/settings_repository.dart';
import 'package:notice_101/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:notice_101/features/settings/domain/usecases/set_locale_usecase.dart';
import 'package:notice_101/features/settings/domain/usecases/set_theme_mode_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'di.g.dart';

/// Dependency injection: everything from storage up to the use cases the
/// notifiers call. Presentation code reads the use case providers and never
/// imports the data layer.
///
/// All of these are `keepAlive`, because [noticeRepository] holds the read
/// state cache and has to live as long as the app.

/// Overridden in `main()` with the instance from
/// `SharedPreferences.getInstance()`, so the rest of the app can read it
/// synchronously.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('Override sharedPreferencesProvider in main().');

/// The Dio client wired to the mock API.
@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  mock.dio.interceptors.add(LoggingInterceptor());
  return mock.dio;
}

@Riverpod(keepAlive: true)
NoticeDummyDataSource noticeRemoteSource(Ref ref) =>
    NoticeDummyDataSource(ref.watch(dioClientProvider));

@Riverpod(keepAlive: true)
NoticesLocalSource noticesLocalSource(Ref ref) =>
    NoticesLocalSource(ref.watch(sharedPreferencesProvider));

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => NoticeRepositoryImpl(
  ref.watch(noticeRemoteSourceProvider),
  ref.watch(noticesLocalSourceProvider),
);

@Riverpod(keepAlive: true)
GetNoticesUseCase getNoticesUseCase(Ref ref) =>
    GetNoticesUseCase(ref.watch(noticeRepositoryProvider));

@Riverpod(keepAlive: true)
MarkNoticeAsReadUseCase markNoticeAsReadUseCase(Ref ref) =>
    MarkNoticeAsReadUseCase(ref.watch(noticeRepositoryProvider));

@Riverpod(keepAlive: true)
MarkAllNoticesAsReadUseCase markAllNoticesAsReadUseCase(Ref ref) =>
    MarkAllNoticesAsReadUseCase(ref.watch(noticeRepositoryProvider));

final localSettingsSourceProvider = Provider<LocalSettingsSource>(
  (ref) => LocalSettingsSource(ref.watch(sharedPreferencesProvider)),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepositoryImpl(ref.watch(localSettingsSourceProvider)),
);

final getSettingsUseCaseProvider = Provider<GetSettingsUseCase>(
  (ref) => GetSettingsUseCase(ref.watch(settingsRepositoryProvider)),
);

final setThemeModeUseCaseProvider = Provider<SetThemeModeUseCase>(
  (ref) => SetThemeModeUseCase(ref.watch(settingsRepositoryProvider)),
);

final setLocaleUseCaseProvider = Provider<SetLocaleUseCase>(
  (ref) => SetLocaleUseCase(ref.watch(settingsRepositoryProvider)),
);
