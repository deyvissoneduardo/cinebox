import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/movies_by_category_model.dart';
import 'movies_view_model.dart';
import 'widgets/genres_box.dart';
import 'widgets/movies_appbar.dart';
import 'widgets/movies_by_category.dart';
import 'widgets/movies_by_gender.dart';
import 'widgets/movies_by_search.dart';

class MoviesScreen extends ConsumerStatefulWidget {
  const MoviesScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends ConsumerState<MoviesScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(moviesViewModelProvider.notifier).fetchMoviesByCategory();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(moviesViewModelProvider);
    return CustomScrollView(
      slivers: [
        MoviesAppBar(),
        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.only(top: 20),
            child: GenresBox(),
          ),
        ),
        SliverToBoxAdapter(
          child: switch (viewModel) {
            MoviesEnum.byCategory => MoviesByCategory(),
            MoviesEnum.bySearch => MoviesBySearch(),
            MoviesEnum.byGenre => MoviesByGender(),
          },
        ),
      ],
    );
  }
}
