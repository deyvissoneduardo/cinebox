import 'package:json_annotation/json_annotation.dart';

import 'package:cinebox/data/models/movie_item.dart';

part 'movie_response.g.dart';

@JsonSerializable()
class MovieResponse {
  final int page;
  final int? totalResult;
  final int? totalpages;
  final List<MovieItem> results;

  factory MovieResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieResponseFromJson(json);

  MovieResponse({
    required this.page,
    this.totalResult,
    this.totalpages,
    required this.results,
  });

  Map<String, dynamic> toJson() => _$MovieResponseToJson(this);
}
