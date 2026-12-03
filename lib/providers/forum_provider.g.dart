// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forum_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Forum)
final forumProvider = ForumProvider._();

final class ForumProvider extends $NotifierProvider<Forum, List<ForumThread>> {
  ForumProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forumProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forumHash();

  @$internal
  @override
  Forum create() => Forum();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ForumThread> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ForumThread>>(value),
    );
  }
}

String _$forumHash() => r'5c35dc2879989e89990e88de362426211e7d90b6';

abstract class _$Forum extends $Notifier<List<ForumThread>> {
  List<ForumThread> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<ForumThread>, List<ForumThread>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<ForumThread>, List<ForumThread>>,
              List<ForumThread>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(threadById)
final threadByIdProvider = ThreadByIdFamily._();

final class ThreadByIdProvider
    extends $FunctionalProvider<ForumThread?, ForumThread?, ForumThread?>
    with $Provider<ForumThread?> {
  ThreadByIdProvider._({
    required ThreadByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'threadByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$threadByIdHash();

  @override
  String toString() {
    return r'threadByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<ForumThread?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ForumThread? create(Ref ref) {
    final argument = this.argument as String;
    return threadById(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ForumThread? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ForumThread?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ThreadByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$threadByIdHash() => r'6a8ce8c0e3622abe250657a121d2006373d5ed5b';

final class ThreadByIdFamily extends $Family
    with $FunctionalFamilyOverride<ForumThread?, String> {
  ThreadByIdFamily._()
    : super(
        retry: null,
        name: r'threadByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ThreadByIdProvider call(String id) =>
      ThreadByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'threadByIdProvider';
}
