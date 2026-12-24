import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:week_2/theme/colors.dart';

import '../utils/cinema_helpers.dart';
import '../data/cinema_data.dart';
import '../data/movie_data.dart';

class Stats extends StatelessWidget {
  const Stats({super.key});
  String get jumlahFilm => movies.length.toString();
  String get jumlahGenre => hitungJumlahGenre(movies).toString();
  String get rataRataRating => hitungRataRataRating(movies).toString();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _buildStatItem(
            jumlahFilm,
            appInfo['statMovies'] ?? '',
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatItem(
            jumlahGenre,
            appInfo['statGenres'] ?? '',
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatItem(
            rataRataRating,
            appInfo['statRating'] ?? '',
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.darkOlive,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: GoogleFonts.londrinaSolid(
              color: AppColors.cream,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.londrinaSolid(
              color: AppColors.cream,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
