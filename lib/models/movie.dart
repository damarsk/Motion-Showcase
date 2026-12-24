class Movie {
  final String title;
  final String genre;
  String? releaseYear;
  final double rating;
  final String bannerAsset;

  Movie({
    required this.title,
    required this.genre,
    this.releaseYear,
    required this.rating,
    required this.bannerAsset,
  });
}
