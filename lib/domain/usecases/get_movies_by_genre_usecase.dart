import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/data/repositories/tmdb/tmdb_repository.dart';
import 'package:cinebox/domain/models/movie.dart';

class GetMoviesByGenreUsecase {
  final TmdbRepository _repository;

  GetMoviesByGenreUsecase({required TmdbRepository repository})
    : _repository = repository;

  Future<Result<List<Movie>>> execute({required int genreId}) async {
    final result = await _repository.getMovieByGenres(genreId: genreId);
    return result;
  }
}
