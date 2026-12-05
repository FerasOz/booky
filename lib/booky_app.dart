import 'package:book_shelf/core/styles/app_themes.dart';
import 'package:book_shelf/feature/discover/presentation/screens/discover_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookyApp extends StatelessWidget {
  const BookyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          themeMode: ThemeMode.system,
          theme: appTheme,
          title: 'Booky',
          debugShowCheckedModeBanner: false,
          home: DiscoverScreen(),
          // onGenerateRoute: appRouters.onGenerateRoute,
          // initialRoute: isLoggedInUser? Routes.appLayoutScreen : Routes.loginScreen,
        );
      },
    );
  }
}