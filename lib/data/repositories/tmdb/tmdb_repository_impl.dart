import 'dart:developer';

import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/data/exceptions/data_exception.dart';
import 'package:cinebox/data/services/tmdb/tmdb_service.dart';
import 'package:cinebox/domain/models/genre.dart';
import 'package:cinebox/domain/models/movie.dart';
import 'package:dio/dio.dart';

import '../../helpers/mapper/movie_mappers.dart';
import './tmdb_repository.dart';

class TmdbRepositoryImpl implements TmdbRepository {
  final TmdbService _service;

  TmdbRepositoryImpl({required TmdbService service}) : _service = service;

  @override
  Future<Result<List<Movie>>> getPopularMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final response = await _service.getPopularMovies(
        language: language,
        page: page,
      );

      return Success(MovieMappers.mapToMovies(response));
    } on DioException catch (e) {
      log('Falha ao buscar filmes populares: ${e.message}', error: e);
      return Failure(DataException('Erro ao buscar filmes populares'));
    }
  }

  @override
  Future<Result<List<Movie>>> getNowPlayingMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final response = await _service.getNowPlayingMovies(
        language: language,
        page: page,
      );

      return Success(MovieMappers.mapToMovies(response));
    } on DioException catch (e) {
      log('Falha ao buscar getNowPlayingMovies: ${e.message}', error: e);
      return Failure(DataException('Erro ao buscar getNowPlayingMovies'));
    }
  }

  @override
  Future<Result<List<Movie>>> getTopRatedMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final response = await _service.getTopRatedMovies(
        language: language,
        page: page,
      );

      return Success(MovieMappers.mapToMovies(response));
    } on DioException catch (e) {
      log('Falha ao buscar getTopRatedMovies: ${e.message}', error: e);
      return Failure(DataException('Erro ao buscar getTopRatedMovies'));
    }
  }

  @override
  Future<Result<List<Movie>>> getUpComingMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final response = await _service.getUpComingMovies(
        language: language,
        page: page,
      );

      return Success(MovieMappers.mapToMovies(response));
    } on DioException catch (e) {
      log('Falha ao buscar getUpComingMovies: ${e.message}', error: e);
      return Failure(DataException('Erro ao buscar getUpComingMovies'));
    }
  }

  @override
  Future<Result<List<Genre>>> getGenres() async {
    try {
      final response = await _service.getMoviesGenres();
      final genres = response.genres
          .map(
            (e) => Genre(id: e.id, name: e.name),
          )
          .toSet()
          .toList();
      return Success(genres);
    } on DioException catch (e) {
      log('Falha ao buscar getGenres: ${e.message}', error: e);
      return Failure(DataException('Erro ao buscar getGenres'));
    }
  }

  @override
  Future<Result<List<Movie>>> getMovieByGenres({required int genreId}) async {
    try {
      final response = await _service.discoveryMovie(
        withGenres: genreId.toString(),
      );
      return Success(MovieMappers.mapToMovies(response));
    } on DioException catch (e) {
      log('Falha ao buscar getMovieByGenres: ${e.message}', error: e);
      return Failure(DataException('Erro ao buscar getMovieByGenres'));
    }
  }

  @override
  Future<Result<List<Movie>>> searchMovie({required String query}) async {
    try {
      final response = await _service.searchMovies(
        query: query,
      );
      return Success(MovieMappers.mapToMovies(response));
    } on DioException catch (e) {
      log('Falha ao buscar searchMovie: ${e.message}', error: e);
      return Failure(DataException('Erro ao buscar searchMovie'));
    }
  }
}
