import 'package:book_shelf/core/dummy_data.dart';
import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:book_shelf/feature/profile/presentation/widgets/preferences_section_widget.dart';
import 'package:book_shelf/feature/profile/presentation/widgets/profile_header_widget.dart';
import 'package:book_shelf/feature/profile/presentation/widgets/reading_overview_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final finishedCount = libraryBooks
        .where((book) => book.status == 'Finished')
        .length;
    final readingCount = libraryBooks
        .where((book) => book.status == 'Reading')
        .length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileHeaderWidget(),
              SizedBox(height: 20.h),
              const Divider(height: 1, color: AppColors.surfaceColor),
              SizedBox(height: 20.h),
              ReadingOverviewWidget(
                totalBooks: libraryBooks.length,
                readingBooks: readingCount,
                finishedBooks: finishedCount,
              ),
              SizedBox(height: 20.h),
              const Divider(height: 1, color: AppColors.surfaceColor),
              SizedBox(height: 20.h),
              const PreferencesSectionWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
