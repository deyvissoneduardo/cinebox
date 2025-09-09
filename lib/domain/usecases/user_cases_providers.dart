import 'package:cinebox/domain/usecases/get_movies_by_category_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/repositories_providers.dart';
import 'get_movies_by_genre_usecase.dart';
import 'get_movies_by_name_usecase.dart';

part 'user_cases_providers.g.dart';

@riverpod
GetMoviesByCategoryUsecase getMoviesByCategoryUsecase(Ref ref) =>
    GetMoviesByCategoryUsecase(repository: ref.read(tmdmRepositoryProvider));

@riverpod
GetMoviesByGenreUsecase getMoviesByGenreUsecase(Ref ref) =>
    GetMoviesByGenreUsecase(repository: ref.read(tmdmRepositoryProvider));

@riverpod
GetMoviesByNameUsecase getMoviesByNameUsecase(Ref ref) =>
    GetMoviesByNameUsecase(repository: ref.read(tmdmRepositoryProvider));
