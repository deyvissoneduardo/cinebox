import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../commands/get_movies_by_categories_command.dart';
import 'movies_box.dart';

class MoviesByCategory extends ConsumerWidget {
  const MoviesByCategory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movies = ref.watch(getMoviesByCategoriesCommandProvider);
    return movies.when(
      loading: () => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stackTrace) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Text('Erro ao carregar filmes: $error'),
        ),
      ),
      data: (data) {
        if (data == null) {
          return Center(
            child: Text('Filme não encontrado'),
          );
        }
        return Container(
          padding: EdgeInsets.only(bottom: 130),
          child: Column(
            children: [
              MoviesBox(
                title: 'Mais Populares',
                movies: data.popularMovies,
              ),
              MoviesBox(
                title: 'Top Filmes',
                movies: data.topRatedMovies,
              ),
              MoviesBox(
                title: 'Em Cartaz',
                movies: data.nowPlayingMovies,
              ),
              MoviesBox(
                title: 'Em Breve',
                movies: data.upComingMovies,
              ),
            ],
          ),
        );
      },
    );
  }
}
