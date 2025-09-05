import 'movie.dart';

class MoviesByCategoryModel {
  final List<Movie> popularMovies;
  final List<Movie> topRatedMovies;
  final List<Movie> nowPlayingMovies;
  final List<Movie> upComingMovies;

  MoviesByCategoryModel({
    required this.popularMovies,
    required this.topRatedMovies,
    required this.nowPlayingMovies,
    required this.upComingMovies,
  });
}
