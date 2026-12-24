import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'data/cinema_data.dart';
import 'theme/colors.dart';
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
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Header(),
                BannerCinema(),
                Stats(),
                MovieList(),
                CustomButton(
                  text: appInfo['seeMore'] ?? '',
                  onPressed: () {
                    debugPrint("Tombol See More ditekan");
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
