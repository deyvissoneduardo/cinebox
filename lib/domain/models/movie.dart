class Movie {
  final int id;
  final String title;
  final String overview;
  final List<int> genderIds;
  final String? posterPath;
  final String? backdropPath;
  final double voteAvarage;
  final String? releaseDate;
  final bool isFavorite;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.genderIds,
    this.posterPath,
    this.backdropPath,
    required this.voteAvarage,
    this.releaseDate,
    this.isFavorite = false,
  });

  Movie copyWith({
    int? id,
    String? title,
    String? overview,
    List<int>? genderIds,
    String? posterPath,
    String? backdropPath,
    double? voteAvarage,
    String? releaseDate,
    bool? isFavorite,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      overview: overview ?? this.overview,
      genderIds: genderIds ?? this.genderIds,
      posterPath: posterPath ?? this.posterPath,
      backdropPath: backdropPath ?? this.backdropPath,
      voteAvarage: voteAvarage ?? this.voteAvarage,
      releaseDate: releaseDate ?? this.releaseDate,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
