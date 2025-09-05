// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_movies_by_categories_command.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(GetMoviesByCategoriesCommand)
const getMoviesByCategoriesCommandProvider =
    GetMoviesByCategoriesCommandProvider._();

final class GetMoviesByCategoriesCommandProvider
    extends
        $NotifierProvider<
          GetMoviesByCategoriesCommand,
          AsyncValue<MoviesByCategoryModel?>
        > {
  const GetMoviesByCategoriesCommandProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getMoviesByCategoriesCommandProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getMoviesByCategoriesCommandHash();

  @$internal
  @override
  GetMoviesByCategoriesCommand create() => GetMoviesByCategoriesCommand();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<MoviesByCategoryModel?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<MoviesByCategoryModel?>>(
        value,
      ),
    );
  }
}

String _$getMoviesByCategoriesCommandHash() =>
    r'54870557ee2506bf9748dd19978b4ebac5b4816b';

abstract class _$GetMoviesByCategoriesCommand
    extends $Notifier<AsyncValue<MoviesByCategoryModel?>> {
  AsyncValue<MoviesByCategoryModel?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<MoviesByCategoryModel?>,
              AsyncValue<MoviesByCategoryModel?>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<MoviesByCategoryModel?>,
                AsyncValue<MoviesByCategoryModel?>
              >,
              AsyncValue<MoviesByCategoryModel?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
