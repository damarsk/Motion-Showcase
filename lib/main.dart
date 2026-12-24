import 'package:material_ui/material_ui.dart';

import 'data/cinema_data.dart';
import 'data/movie_data.dart';
import 'theme/colors.dart';
import 'utils/cinema_helpers.dart';
import 'widgets/header.dart';
import 'widgets/banner.dart';
import 'widgets/stats.dart';
import 'widgets/movieList.dart';
import 'widgets/button.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppColors.cream,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(children: [Header(), BannerCinema()]),
          ),
        ),
      ),
    );
  }
}
