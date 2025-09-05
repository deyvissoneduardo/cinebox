import 'package:cinebox/data/models/movie_response.dart';
import 'package:cinebox/domain/models/movie.dart';

class MovieMappers {
  static List<Movie> mapToMovies(MovieResponse response) {
    return response.results
        .map(
          (movie) => Movie(
            id: movie.id,
            title: movie.title,
            overview: movie.overview,
            posterPath: movie.posterPath,
            backdropPath: movie.backdropPath,
            releaseDate: movie.releaseDate,
            voteAvarage: movie.voteAvarage ?? 0.0,
            genderIds: movie.genderIds ?? [],
          ),
        )
        .toList();
  }
}
