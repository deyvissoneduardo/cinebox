import 'package:cinebox/domain/models/genre.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/result/result.dart';
import '../../data/repositories/repositories_providers.dart';

part 'get_genres_command.g.dart';

@riverpod
class GetGenresCommand extends _$GetGenresCommand {
  @override
  Future<List<Genre>> build() async {
    final result = await ref.read(tmdmRepositoryProvider).getGenres();

    return switch (result) {
      Success(value: final genres) => genres,
      Failure(error: final exception) => throw exception,
    };
  }
}
