import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/domain/models/usecases/user_cases_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/movies_by_category_model.dart';

part 'get_movies_by_categories_command.g.dart';

@riverpod
class GetMoviesByCategoriesCommand extends _$GetMoviesByCategoriesCommand {
  @override
  AsyncValue<MoviesByCategoryModel?> build() {
    return const AsyncData(null);
  }

  Future<void> execute() async {
    state = AsyncLoading();
    final getMovieByCategoryUC = ref.read(getMoviesByCategoryUsecaseProvider);
    final result = await getMovieByCategoryUC.execute();
    state = switch (result) {
      Success(value: final movies) => AsyncData(movies),
      Failure(error: final exception) => AsyncError(exception, StackTrace.current),
    };
  }
}
