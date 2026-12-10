// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesNotifier)
final noticesProvider = NoticesNotifierProvider._();

final class NoticesNotifierProvider
    extends $NotifierProvider<NoticesNotifier, NoticesState> {
  NoticesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesNotifierHash();

  @$internal
  @override
  NoticesNotifier create() => NoticesNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesState>(value),
    );
  }
}

String _$noticesNotifierHash() => r'14cb2ef5eb570e465284dc61f3c70dc5bd1360a2';

abstract class _$NoticesNotifier extends $Notifier<NoticesState> {
  NoticesState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticesState, NoticesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticesState, NoticesState>,
              NoticesState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
