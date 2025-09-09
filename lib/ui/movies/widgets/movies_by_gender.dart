import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../commands/get_movies_by_genre_command.dart';
import 'movies_box.dart';

class MoviesByGender extends ConsumerWidget {
  const MoviesByGender({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movie = ref.watch(getMoviesByGenreCommandProvider);
    return movie.when(
      error: (error, stackTrace) => Center(
        child: Text(
          'Erro ao carregar filmes',
          style: TextStyle(color: Colors.white),
        ),
      ),
      loading: () => Center(
        child: CircularProgressIndicator(),
      ),
      data: (data) {
        return Container(
          margin: EdgeInsets.only(bottom: 130),
          child: MoviesBox(
            title: 'Filmes Encontrados',
            vertical: true,
            movies: data,
          ),
        );
      },
    );
  }
}
