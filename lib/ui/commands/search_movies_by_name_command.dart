import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/domain/models/movie.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/usecases/user_cases_providers.dart';

part 'search_movies_by_name_command.g.dart';

@riverpod
class SearchMoviesByNameCommand extends _$SearchMoviesByNameCommand {
  @override
  AsyncValue<List<Movie>> build() => AsyncLoading();

  Future<void> execute(String query) async {
    state = const AsyncLoading();
    final searchMoviesUC = ref.read(getMoviesByNameUsecaseProvider);
    final result = await searchMoviesUC.execute(query: query);
    state = switch (result) {
      Success(value: final movies) => AsyncData(movies),
      Failure(error: final exception) => AsyncError(
        exception,
        StackTrace.current,
      ),
    };
  }
}
