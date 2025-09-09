import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/domain/models/movie.dart';

import '../../../domain/models/genre.dart';

abstract interface class TmdbRepository {
  Future<Result<List<Movie>>> getPopularMovies({String language, int page});

  Future<Result<List<Movie>>> getTopRatedMovies({String language, int page});

  Future<Result<List<Movie>>> getNowPlayingMovies({String language, int page});

  Future<Result<List<Movie>>> getUpComingMovies({String language, int page});

  Future<Result<List<Genre>>> getGenres();

  Future<Result<List<Movie>>> getMovieByGenres({required int genreId});

  Future<Result<List<Movie>>> searchMovie({required String query});
}
