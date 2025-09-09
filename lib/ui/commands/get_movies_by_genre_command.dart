import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/domain/models/movie.dart';
import 'package:cinebox/domain/usecases/user_cases_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_movies_by_genre_command.g.dart';

@riverpod
class GetMoviesByGenreCommand extends _$GetMoviesByGenreCommand {
  @override
  AsyncValue<List<Movie>> build() => AsyncLoading();

  Future<void> execute(int genreId) async {
    state = const AsyncLoading();
    final genreUC = ref.read(getMoviesByGenreUsecaseProvider);
    final result = await genreUC.execute(genreId: genreId);
    state = switch (result) {
      Success(value: final movies) => AsyncData(movies),
      Failure(error: final exception) => AsyncError(
        exception,
        StackTrace.current,
      ),
    };
  }
}
