// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(faqs)
final faqsProvider = FaqsProvider._();

final class FaqsProvider
    extends $FunctionalProvider<List<FaqItem>, List<FaqItem>, List<FaqItem>>
    with $Provider<List<FaqItem>> {
  FaqsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'faqsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$faqsHash();

  @$internal
  @override
  $ProviderElement<List<FaqItem>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<FaqItem> create(Ref ref) {
    return faqs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<FaqItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<FaqItem>>(value),
    );
  }
}

String _$faqsHash() => r'39fd02816c4e8ab03f41b3754797b87fed6e2b98';

@ProviderFor(studyMaterials)
final studyMaterialsProvider = StudyMaterialsProvider._();

final class StudyMaterialsProvider
    extends
        $FunctionalProvider<
          List<StudyMaterial>,
          List<StudyMaterial>,
          List<StudyMaterial>
        >
    with $Provider<List<StudyMaterial>> {
  StudyMaterialsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'studyMaterialsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$studyMaterialsHash();

  @$internal
  @override
  $ProviderElement<List<StudyMaterial>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<StudyMaterial> create(Ref ref) {
    return studyMaterials(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<StudyMaterial> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<StudyMaterial>>(value),
    );
  }
}

String _$studyMaterialsHash() => r'77533f5d61af2094ff28db45148ce4c58493a7ad';

@ProviderFor(quizModels)
final quizModelsProvider = QuizModelsProvider._();

final class QuizModelsProvider
    extends
        $FunctionalProvider<List<QuizModel>, List<QuizModel>, List<QuizModel>>
    with $Provider<List<QuizModel>> {
  QuizModelsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizModelsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quizModelsHash();

  @$internal
  @override
  $ProviderElement<List<QuizModel>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<QuizModel> create(Ref ref) {
    return quizModels(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<QuizModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<QuizModel>>(value),
    );
  }
}

String _$quizModelsHash() => r'038bab10f1a8a0960764c4f0db0ebe42d3a7672b';

@ProviderFor(notifications)
final notificationsProvider = NotificationsProvider._();

final class NotificationsProvider
    extends
        $FunctionalProvider<
          List<AppNotification>,
          List<AppNotification>,
          List<AppNotification>
        >
    with $Provider<List<AppNotification>> {
  NotificationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsHash();

  @$internal
  @override
  $ProviderElement<List<AppNotification>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<AppNotification> create(Ref ref) {
    return notifications(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<AppNotification> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<AppNotification>>(value),
    );
  }
}

String _$notificationsHash() => r'8024ca854348418103fdbb16bb54896a5e4db6ae';

@ProviderFor(leaderboard)
final leaderboardProvider = LeaderboardFamily._();

final class LeaderboardProvider
    extends
        $FunctionalProvider<
          List<LeaderboardEntry>,
          List<LeaderboardEntry>,
          List<LeaderboardEntry>
        >
    with $Provider<List<LeaderboardEntry>> {
  LeaderboardProvider._({
    required LeaderboardFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'leaderboardProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$leaderboardHash();

  @override
  String toString() {
    return r'leaderboardProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<LeaderboardEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<LeaderboardEntry> create(Ref ref) {
    final argument = this.argument as String;
    return leaderboard(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<LeaderboardEntry> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<LeaderboardEntry>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LeaderboardProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$leaderboardHash() => r'8e03c993ff07a75515cda2d4512e4ec38dd3d1fd';

final class LeaderboardFamily extends $Family
    with $FunctionalFamilyOverride<List<LeaderboardEntry>, String> {
  LeaderboardFamily._()
    : super(
        retry: null,
        name: r'leaderboardProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LeaderboardProvider call(String scope) =>
      LeaderboardProvider._(argument: scope, from: this);

  @override
  String toString() => r'leaderboardProvider';
}
