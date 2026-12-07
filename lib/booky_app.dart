import 'package:book_shelf/app/cubit/app_cubit.dart';
import 'package:book_shelf/app/ui/page/main_shell_page.dart';
import 'package:book_shelf/core/styles/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
          home: BlocProvider(
            create: (context) => AppCubit(),
            child: MainShellPage(),
          ),
          // onGenerateRoute: appRouters.onGenerateRoute,
          // initialRoute: isLoggedInUser? Routes.appLayoutScreen : Routes.loginScreen,
        );
      },
    );
  }
}
