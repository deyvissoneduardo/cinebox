import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'movies_box.dart';

class MoviesByCategory extends ConsumerStatefulWidget {
  const MoviesByCategory({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _MoviesByCategoryState();
}

class _MoviesByCategoryState extends ConsumerState<MoviesByCategory> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 130),
      child: Column(
        children: [
          MoviesBox(
            title: 'Mais Populares',
          ),
          MoviesBox(
            title: 'Top Filmes',
          ),
        ],
      ),
    );
  }
}
