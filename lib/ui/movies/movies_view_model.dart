import 'package:cinebox/ui/commands/get_movies_by_categories_command.dart';
import 'package:cinebox/ui/commands/search_movies_by_name_command.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../commands/get_movies_by_genre_command.dart';

part 'movies_view_model.g.dart';

enum MoviesEnum { byCategory, bySearch, byGenre }

@riverpod
class MoviesViewModel extends _$MoviesViewModel {
  @override
  MoviesEnum build() => MoviesEnum.byCategory;

  Future<void> changeView(MoviesEnum moviesEnum) async {
    state = moviesEnum;
    await Future.delayed(Duration(milliseconds: 300));
  }

  Future<void> fetchMoviesByCategory() async {
    await changeView(MoviesEnum.byCategory);
    ref.read(getMoviesByCategoriesCommandProvider.notifier).execute();
  }

  Future<void> fetchMoviesByGenre(int genreId) async {
    await changeView(MoviesEnum.byGenre);
    ref.read(getMoviesByGenreCommandProvider.notifier).execute(genreId);
  }

  Future<void> fetchMoviesBySearch(String query) async {
    await changeView(MoviesEnum.bySearch);
    ref.read(searchMoviesByNameCommandProvider.notifier).execute(query);
  }
}
