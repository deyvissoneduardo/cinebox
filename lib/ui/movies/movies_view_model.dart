import 'package:cinebox/ui/commands/get_movies_by_categories_command.dart';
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
    changeView(MoviesEnum.byCategory);
    ref.read(getMoviesByCategoriesCommandProvider.notifier).execute();
  }

  Future<void> fetchMoviesByGenre(int genreId) async {
    changeView(MoviesEnum.byGenre);
    ref.read(getMoviesByGenreCommandProvider.notifier).execute(genreId);
  }
}
