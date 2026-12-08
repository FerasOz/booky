import 'package:book_shelf/app/cubit/app_state.dart';
import 'package:book_shelf/core/constants/constants.dart';
import 'package:book_shelf/feature/discover/presentation/screens/discover_screen.dart';
import 'package:book_shelf/feature/my_library/presentation/screen/my_library_screen.dart';
import 'package:book_shelf/feature/profile/presentation/profile_screen.dart';
import 'package:book_shelf/feature/reading_progress/presentation/reading_progress_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppState());
  final List<Widget> screens = [
    DiscoverScreen(),
    MyLibraryScreen(),
    ReadingProgressScreen(),
    ProfileScreen(),
  ];
  void changeBottomNav(int index) {
    emit(
      state.copyWith(
        changeBottomNavStatus: RequestsStatus.success,
        currentIndex: index,
      ),
    );
  }
}
