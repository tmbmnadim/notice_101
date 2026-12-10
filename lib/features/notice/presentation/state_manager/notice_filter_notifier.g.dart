// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFilterNotifier)
final noticeFilterProvider = NoticeFilterNotifierProvider._();

final class NoticeFilterNotifierProvider
    extends $NotifierProvider<NoticeFilterNotifier, NoticeFilterState> {
  NoticeFilterNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterNotifierHash();

  @$internal
  @override
  NoticeFilterNotifier create() => NoticeFilterNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilterState>(value),
    );
  }
}

String _$noticeFilterNotifierHash() =>
    r'd02d04564f4c0f4478d5b907fadbfc920c034ca3';

abstract class _$NoticeFilterNotifier extends $Notifier<NoticeFilterState> {
  NoticeFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilterState, NoticeFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilterState, NoticeFilterState>,
              NoticeFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
