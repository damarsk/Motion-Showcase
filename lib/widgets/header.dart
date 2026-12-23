import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.cream,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "DaCinema",
            style: GoogleFonts.londrinaSolid(
              color: AppColors.darkBrown,
              fontSize: 38,
              height: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Koleksi Film Terbaik",
            style: GoogleFonts.poppins(
              color: AppColors.darkBrown,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
