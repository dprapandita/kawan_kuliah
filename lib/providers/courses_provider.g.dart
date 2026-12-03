// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'courses_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Courses)
final coursesProvider = CoursesProvider._();

final class CoursesProvider extends $NotifierProvider<Courses, List<Course>> {
  CoursesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coursesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coursesHash();

  @$internal
  @override
  Courses create() => Courses();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Course> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Course>>(value),
    );
  }
}

String _$coursesHash() => r'15ef631b2d171d92182da46dad945cd04b2a4224';

abstract class _$Courses extends $Notifier<List<Course>> {
  List<Course> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Course>, List<Course>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Course>, List<Course>>,
              List<Course>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(courseById)
final courseByIdProvider = CourseByIdFamily._();

final class CourseByIdProvider
    extends $FunctionalProvider<Course?, Course?, Course?>
    with $Provider<Course?> {
  CourseByIdProvider._({
    required CourseByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'courseByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$courseByIdHash();

  @override
  String toString() {
    return r'courseByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Course?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Course? create(Ref ref) {
    final argument = this.argument as String;
    return courseById(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Course? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Course?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CourseByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$courseByIdHash() => r'd175ba10eedae7d5e4abedc9d5f99cc8c468fafc';

final class CourseByIdFamily extends $Family
    with $FunctionalFamilyOverride<Course?, String> {
  CourseByIdFamily._()
    : super(
        retry: null,
        name: r'courseByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CourseByIdProvider call(String id) =>
      CourseByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'courseByIdProvider';
}
