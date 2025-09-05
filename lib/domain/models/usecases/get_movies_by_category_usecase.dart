import 'package:cinebox/data/repositories/tmdb/tmdb_repository.dart';
import 'package:cinebox/domain/models/movie.dart';

import '../../../core/result/result.dart';
import '../movies_by_category.dart';

class GetMoviesByCategoryUsecase {
  final TmdbRepository _repository;

  GetMoviesByCategoryUsecase({required TmdbRepository repository})
    : _repository = repository;

  Future<Result<MoviesByCategory>> execute() async {
    final results = await Future.wait([
      _repository.getPopularMovies(),
      _repository.getTopRatedMovies(),
      _repository.getNowPlayingMovies(),
      _repository.getUpComingMovies(),
    ]);

    if (results case [
      Success<List<Movie>>(value: final popular),
      Success<List<Movie>>(value: final topRated),
      Success<List<Movie>>(value: final nowPlaying),
      Success<List<Movie>>(value: final upComing),
    ]) {
      return Success(
        MoviesByCategory(
          popularMovies: popular,
          topRatedMovies: topRated,
          nowPlayingMovies: nowPlaying,
          upComingMovies: upComing,
        ),
      );
    }
    final error =
        results.firstWhere(
              (result) => result is Failure,
              orElse: () => Failure(Exception('Erro desconhecido')),
            )
            as Failure;

    return Failure(Exception(error.toString()));
  }
}
