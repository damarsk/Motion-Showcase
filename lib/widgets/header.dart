import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../data/cinema_data.dart';
import '../theme/colors.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/icons/logo.png',
              width: 48,
              height: 78,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appInfo['name'] ?? '',
                  style: GoogleFonts.londrinaSolid(
                    color: AppColors.darkBrown,
                    fontSize: 38,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  appInfo['tagline'] ?? '',
                  style: GoogleFonts.poppins(
                    color: AppColors.darkBrown,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
