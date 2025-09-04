import 'package:json_annotation/json_annotation.dart';

part 'movie_details_response.g.dart';

@JsonSerializable()
class MovieDetailsResponse {
  final String title;
  final String overview;
  final String releaseDate;
  final int runTime;
  final double voteAvergage;
  final int voteCount;
  final Images images;
  final Credits credits;
  final List<MovieDetailsGenreResponse> genres;
  final Videos videos;

  factory MovieDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsResponseFromJson(json);

  MovieDetailsResponse({
    required this.title,
    required this.overview,
    required this.releaseDate,
    required this.runTime,
    required this.voteAvergage,
    required this.voteCount,
    required this.images,
    required this.credits,
    required this.genres,
    required this.videos,
  });

  Map<String, dynamic> toJson() => _$MovieDetailsResponseToJson(this);
}

@JsonSerializable()
class Images {
  final List<MovieDetailsBackdropResponse> backdrops;

  Images({required this.backdrops});

  factory Images.fromJson(Map<String, dynamic> json) => _$ImagesFromJson(json);

  Map<String, dynamic> toJson() => _$ImagesToJson(this);
}

@JsonSerializable()
class MovieDetailsBackdropResponse {
  final String filePath;

  MovieDetailsBackdropResponse({
    required this.filePath,
  });

  factory MovieDetailsBackdropResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsBackdropResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MovieDetailsBackdropResponseToJson(this);
}

@JsonSerializable()
class Credits {
  final List<CastResponse> cast;

  Credits({required this.cast});

  factory Credits.fromJson(Map<String, dynamic> json) =>
      _$CreditsFromJson(json);

  Map<String, dynamic> toJson() => _$CreditsToJson(this);
}

@JsonSerializable()
class CastResponse {
  final String name;
  final String character;
  @JsonKey(defaultValue: '')
  final String profilePath;

  CastResponse({
    required this.name,
    required this.character,
    required this.profilePath,
  });

  factory CastResponse.fromJson(Map<String, dynamic> json) =>
      _$CastResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CastResponseToJson(this);
}

@JsonSerializable()
class MovieDetailsGenreResponse {
  final int id;
  final String name;

  factory MovieDetailsGenreResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsGenreResponseFromJson(json);

  MovieDetailsGenreResponse({required this.id, required this.name});

  Map<String, dynamic> toJson() => _$MovieDetailsGenreResponseToJson(this);
}

@JsonSerializable()
class Videos {
  final List<VideosResponse> result;

  factory Videos.fromJson(Map<String, dynamic> json) => _$VideosFromJson(json);

  Videos({
    required this.result,
  });

  Map<String, dynamic> toJson() => _$VideosToJson(this);
}

@JsonSerializable()
class VideosResponse {
  final String key;

  factory VideosResponse.fromJson(Map<String, dynamic> json) =>
      _$VideosResponseFromJson(json);

  VideosResponse({
    required this.key,
  });

  Map<String, dynamic> toJson() => _$VideosResponseToJson(this);
}
