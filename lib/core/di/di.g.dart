// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'di.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Dependency injection: everything from storage up to the use cases the
/// notifiers call. Presentation code reads the use case providers and never
/// imports the data layer.
///
/// All of these are `keepAlive`, because [noticeRepository] holds the read
/// state cache and has to live as long as the app.
/// Overridden in `main()` with the instance from
/// `SharedPreferences.getInstance()`, so the rest of the app can read it
/// synchronously.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// Dependency injection: everything from storage up to the use cases the
/// notifiers call. Presentation code reads the use case providers and never
/// imports the data layer.
///
/// All of these are `keepAlive`, because [noticeRepository] holds the read
/// state cache and has to live as long as the app.
/// Overridden in `main()` with the instance from
/// `SharedPreferences.getInstance()`, so the rest of the app can read it
/// synchronously.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Dependency injection: everything from storage up to the use cases the
  /// notifiers call. Presentation code reads the use case providers and never
  /// imports the data layer.
  ///
  /// All of these are `keepAlive`, because [noticeRepository] holds the read
  /// state cache and has to live as long as the app.
  /// Overridden in `main()` with the instance from
  /// `SharedPreferences.getInstance()`, so the rest of the app can read it
  /// synchronously.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'1d918febfb0fbc49ea16643d1c4a79dfd24e50ca';

/// The Dio client wired to the mock API.

@ProviderFor(dioClient)
final dioClientProvider = DioClientProvider._();

/// The Dio client wired to the mock API.

final class DioClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// The Dio client wired to the mock API.
  DioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioClientHash() => r'840bef7670a919de7de70cebd9594b49fae9de2a';

@ProviderFor(noticeRemoteSource)
final noticeRemoteSourceProvider = NoticeRemoteSourceProvider._();

final class NoticeRemoteSourceProvider
    extends
        $FunctionalProvider<
          NoticeDummyDataSource,
          NoticeDummyDataSource,
          NoticeDummyDataSource
        >
    with $Provider<NoticeDummyDataSource> {
  NoticeRemoteSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRemoteSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRemoteSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeDummyDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeDummyDataSource create(Ref ref) {
    return noticeRemoteSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDummyDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDummyDataSource>(value),
    );
  }
}

String _$noticeRemoteSourceHash() =>
    r'a089c5d7ace81fb4e8fb78cfe47db0038bfbfdbd';

@ProviderFor(noticesLocalSource)
final noticesLocalSourceProvider = NoticesLocalSourceProvider._();

final class NoticesLocalSourceProvider
    extends
        $FunctionalProvider<
          NoticesLocalSource,
          NoticesLocalSource,
          NoticesLocalSource
        >
    with $Provider<NoticesLocalSource> {
  NoticesLocalSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesLocalSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesLocalSourceHash();

  @$internal
  @override
  $ProviderElement<NoticesLocalSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesLocalSource create(Ref ref) {
    return noticesLocalSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesLocalSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesLocalSource>(value),
    );
  }
}

String _$noticesLocalSourceHash() =>
    r'2ed0ce43aed7c4d8dc37ed0e3dd68c3cf317fa17';

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'2f20666a914496203ae45b7a418f93703fced4a6';

@ProviderFor(getNoticesUseCase)
final getNoticesUseCaseProvider = GetNoticesUseCaseProvider._();

final class GetNoticesUseCaseProvider
    extends
        $FunctionalProvider<
          GetNoticesUseCase,
          GetNoticesUseCase,
          GetNoticesUseCase
        >
    with $Provider<GetNoticesUseCase> {
  GetNoticesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetNoticesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetNoticesUseCase create(Ref ref) {
    return getNoticesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNoticesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNoticesUseCase>(value),
    );
  }
}

String _$getNoticesUseCaseHash() => r'9983ea45dd15905c716b17beb528c18b36824f56';

@ProviderFor(markNoticeAsReadUseCase)
final markNoticeAsReadUseCaseProvider = MarkNoticeAsReadUseCaseProvider._();

final class MarkNoticeAsReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkNoticeAsReadUseCase,
          MarkNoticeAsReadUseCase,
          MarkNoticeAsReadUseCase
        >
    with $Provider<MarkNoticeAsReadUseCase> {
  MarkNoticeAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeAsReadUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeAsReadUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkNoticeAsReadUseCase create(Ref ref) {
    return markNoticeAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeAsReadUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeAsReadUseCase>(value),
    );
  }
}

String _$markNoticeAsReadUseCaseHash() =>
    r'c2b122af92a673946ff3cee8ac5732661edf7472';

@ProviderFor(markAllNoticesAsReadUseCase)
final markAllNoticesAsReadUseCaseProvider =
    MarkAllNoticesAsReadUseCaseProvider._();

final class MarkAllNoticesAsReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkAllNoticesAsReadUseCase,
          MarkAllNoticesAsReadUseCase,
          MarkAllNoticesAsReadUseCase
        >
    with $Provider<MarkAllNoticesAsReadUseCase> {
  MarkAllNoticesAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllNoticesAsReadUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllNoticesAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkAllNoticesAsReadUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAllNoticesAsReadUseCase create(Ref ref) {
    return markAllNoticesAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllNoticesAsReadUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllNoticesAsReadUseCase>(value),
    );
  }
}

String _$markAllNoticesAsReadUseCaseHash() =>
    r'6477b2e3215fb6685acfb1ba6c689f239383d37b';
