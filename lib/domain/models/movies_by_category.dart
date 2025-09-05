import 'movie.dart';

class MoviesByCategory {
  final List<Movie> popularMovies;
  final List<Movie> topRatedMovies;
  final List<Movie> nowPlayingMovies;
  final List<Movie> upComingMovies;

  MoviesByCategory({
    required this.popularMovies,
    required this.topRatedMovies,
    required this.nowPlayingMovies,
    required this.upComingMovies,
  });
}
