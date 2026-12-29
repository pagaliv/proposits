// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'44154e51c3f3079ee293d8ad0ebd1e17cca871ed';

@ProviderFor(goalDao)
final goalDaoProvider = GoalDaoProvider._();

final class GoalDaoProvider
    extends $FunctionalProvider<GoalDao, GoalDao, GoalDao>
    with $Provider<GoalDao> {
  GoalDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goalDaoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goalDaoHash();

  @$internal
  @override
  $ProviderElement<GoalDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoalDao create(Ref ref) {
    return goalDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoalDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoalDao>(value),
    );
  }
}

String _$goalDaoHash() => r'6e956f731b1a6f51211fd2294e517302b8b22ca2';

@ProviderFor(goalRepository)
final goalRepositoryProvider = GoalRepositoryProvider._();

final class GoalRepositoryProvider
    extends $FunctionalProvider<GoalRepository, GoalRepository, GoalRepository>
    with $Provider<GoalRepository> {
  GoalRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goalRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goalRepositoryHash();

  @$internal
  @override
  $ProviderElement<GoalRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoalRepository create(Ref ref) {
    return goalRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoalRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoalRepository>(value),
    );
  }
}

String _$goalRepositoryHash() => r'257ceb86b0da841a53d9220618ab33a5ce153a0a';

@ProviderFor(SelectedYear)
final selectedYearProvider = SelectedYearProvider._();

final class SelectedYearProvider extends $NotifierProvider<SelectedYear, int> {
  SelectedYearProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedYearProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedYearHash();

  @$internal
  @override
  SelectedYear create() => SelectedYear();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$selectedYearHash() => r'0501c5df84d3ac66c4650c9bb4266e05c7b6a333';

abstract class _$SelectedYear extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(activeGoals)
final activeGoalsProvider = ActiveGoalsFamily._();

final class ActiveGoalsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Goal>>,
          List<Goal>,
          Stream<List<Goal>>
        >
    with $FutureModifier<List<Goal>>, $StreamProvider<List<Goal>> {
  ActiveGoalsProvider._({
    required ActiveGoalsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'activeGoalsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$activeGoalsHash();

  @override
  String toString() {
    return r'activeGoalsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Goal>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Goal>> create(Ref ref) {
    final argument = this.argument as int;
    return activeGoals(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ActiveGoalsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$activeGoalsHash() => r'95e6a0a5a56300fbc2dc9b080bb1241fa50b2814';

final class ActiveGoalsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Goal>>, int> {
  ActiveGoalsFamily._()
    : super(
        retry: null,
        name: r'activeGoalsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ActiveGoalsProvider call(int year) =>
      ActiveGoalsProvider._(argument: year, from: this);

  @override
  String toString() => r'activeGoalsProvider';
}

@ProviderFor(goal)
final goalProvider = GoalFamily._();

final class GoalProvider
    extends $FunctionalProvider<AsyncValue<Goal?>, Goal?, Stream<Goal?>>
    with $FutureModifier<Goal?>, $StreamProvider<Goal?> {
  GoalProvider._({
    required GoalFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'goalProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$goalHash();

  @override
  String toString() {
    return r'goalProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Goal?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Goal?> create(Ref ref) {
    final argument = this.argument as String;
    return goal(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GoalProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$goalHash() => r'd8b9eab43cca210023ee6404700c436961d1a142';

final class GoalFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Goal?>, String> {
  GoalFamily._()
    : super(
        retry: null,
        name: r'goalProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GoalProvider call(String id) => GoalProvider._(argument: id, from: this);

  @override
  String toString() => r'goalProvider';
}

@ProviderFor(editableGoal)
final editableGoalProvider = EditableGoalFamily._();

final class EditableGoalProvider
    extends $FunctionalProvider<AsyncValue<Goal?>, Goal?, FutureOr<Goal?>>
    with $FutureModifier<Goal?>, $FutureProvider<Goal?> {
  EditableGoalProvider._({
    required EditableGoalFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'editableGoalProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$editableGoalHash();

  @override
  String toString() {
    return r'editableGoalProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Goal?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Goal?> create(Ref ref) {
    final argument = this.argument as String;
    return editableGoal(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EditableGoalProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$editableGoalHash() => r'601947368a6273744fe749adbb5ceef63f0dedf4';

final class EditableGoalFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Goal?>, String> {
  EditableGoalFamily._()
    : super(
        retry: null,
        name: r'editableGoalProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EditableGoalProvider call(String id) =>
      EditableGoalProvider._(argument: id, from: this);

  @override
  String toString() => r'editableGoalProvider';
}
