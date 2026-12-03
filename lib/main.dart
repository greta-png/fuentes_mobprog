import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'constants.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Kunin ang laki ng window para malaman kung laptop o phone.
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final windowSize = view.physicalSize / view.devicePixelRatio;
    final isWide = windowSize.width > 700;

    return ScreenUtilInit(
      // Laptop: design size = laki ng window, kaya hindi nagiging higante.
      // Phone: 360 x 690 pa rin.
      designSize: isWide ? windowSize : const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          scrollBehavior: const _CleanScrollBehavior(),
          title: 'Face2Face',
          theme: ThemeData(
            primaryColor: AppColors.facebookBlue,
            scaffoldBackgroundColor: AppColors.background,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.white,
              elevation: 1,
            ),
          ),
          // Nasa gitna ang app at may maximum na lapad na 600.
          builder: (context, child) {
            return Container(
              color: AppColors.background,
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          initialRoute: '/home',
          routes: {
            '/home': (context) => const HomeScreen(),
            '/newsfeed': (context) => const NewsFeedScreen(),
          },
        );
      },
    );
  }
}

/// Disables Android 12+ Material 3's stretching overscroll effect so lists
/// scroll cleanly without vertically elongating cards at the edges.
class _CleanScrollBehavior extends MaterialScrollBehavior {
  const _CleanScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}