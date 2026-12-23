import 'package:material_ui/material_ui.dart';

import '../models/movie.dart';
import '../theme/colors.dart';

double hitungRataRataRating(List<Movie> daftarFilm) {
  if (daftarFilm.isEmpty) {
    return 0;
  }
  double total = 0;
  for (final film in daftarFilm) {
    total += film.rating;
  }
  return total / daftarFilm.length;
}

int hitungJumlahGenre(List<Movie> daftarFilm) {
  final Set<String> genreUnik = {};
  for (final film in daftarFilm) {
    genreUnik.add(film.genre);
  }
  return genreUnik.length;
}

Color getStarColor(double rating) =>
    rating >= 4.8 ? AppColors.starHighlight : AppColors.cream;
