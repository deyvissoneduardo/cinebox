import 'package:flutter/material.dart';

import '../../../domain/models/movie.dart';
import '../../core/widgets/movie_card.dart';

class MoviesBox extends StatelessWidget {
  final String title;
  final bool vertical;
  final List<Movie> movies;
  const MoviesBox({
    super.key,
    required this.title,
    required this.movies,
    this.vertical = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 32, bottom: 24),
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.start,
          ),
        ),
        Visibility(
          visible: !vertical,
          replacement: Center(
            child: Wrap(
              spacing: 20,
              runSpacing: 20,
              runAlignment: WrapAlignment.center,
              children: [
                for (var movie in movies)
                  MovieCard(
                    id: movie.id,
                    imageUrl:
                        'http://images.tmdb.org/t/p/w154/${movie.posterPath!}',
                    title: movie.title,
                    year:
                        movie.releaseDate != null &&
                            movie.releaseDate!.isNotEmpty
                        ? DateTime.parse(movie.releaseDate!).year
                        : DateTime.now().year,
                    isFavorite: false,
                  ),
              ],
            ),
          ),
          child: SizedBox(
            width: double.infinity,
            height: 253,
            child: ListView.builder(
              itemCount: movies.length,
              physics: BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(left: 20),
              itemBuilder: (context, index) {
                final movie = movies[index];
                return Container(
                  margin: EdgeInsets.only(right: 16),
                  child: MovieCard(
                    id: movie.id,
                    imageUrl:
                        'http://images.tmdb.org/t/p/w154/${movie.posterPath!}',
                    title: movie.title,
                    year:
                        movie.releaseDate != null &&
                            movie.releaseDate!.isNotEmpty
                        ? DateTime.parse(movie.releaseDate!).year
                        : DateTime.now().year,
                    isFavorite: false,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
