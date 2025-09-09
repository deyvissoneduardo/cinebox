import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/data/repositories/tmdb/tmdb_repository.dart';
import 'package:cinebox/domain/models/movie.dart';

class GetMoviesByNameUsecase {
  final TmdbRepository _repository;

  GetMoviesByNameUsecase({required TmdbRepository repository})
    : _repository = repository;

  Future<Result<List<Movie>>> execute({required String query}) async {
    final result = await _repository.searchMovie(query: query);
    return result;
  }
}
