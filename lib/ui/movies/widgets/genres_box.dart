import 'package:cinebox/ui/core/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../commands/get_genres_command.dart';
import '../movies_view_model.dart';

class GenresBox extends ConsumerStatefulWidget {
  const GenresBox({super.key});

  @override
  ConsumerState<GenresBox> createState() => _GenresBoxState();
}

class _GenresBoxState extends ConsumerState<GenresBox> {
  final selectedGenre = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final genres = ref.watch(getGenresCommandProvider);

    return genres.when(
      error: (error, stackTrace) => Center(
        child: Text(
          'Erro ao carregar gêneros',
          style: TextStyle(color: Colors.white),
        ),
      ),
      loading: () => Center(
        child: CircularProgressIndicator(),
      ),
      data: (data) {
        return SizedBox(
          height: 25,
          child: ListView.builder(
            itemCount: data.length,
            padding: EdgeInsets.only(left: 16),
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final genre = data[index];
              return InkWell(
                onTap: () {
                  // if (selectedGenre.value == genre.id) {
                  //   selectedGenre.value = 0;
                  //   ref
                  //       .read(moviesViewModelProvider.notifier)
                  //       .fetchMoviesByGenre(0);
                  //   return;
                  // }
                  selectedGenre.value = genre.id;
                  ref
                      .read(moviesViewModelProvider.notifier)
                      .fetchMoviesByGenre(genre.id);
                },
                borderRadius: BorderRadius.circular(20),
                child: ValueListenableBuilder(
                  valueListenable: selectedGenre,
                  builder: (context, value, child) {
                    return Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      margin: EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: value == genre.id
                            ? AppColors.redColor
                            : AppColors.darkGrey,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        genre.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
