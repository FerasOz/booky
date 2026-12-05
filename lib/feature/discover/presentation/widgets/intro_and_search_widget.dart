import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IntroAndSearchWidget extends StatelessWidget {
  const IntroAndSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, Reader! 👋',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        SizedBox(height: 8.h),
        Text(
          'Find your next read',
          style: Theme.of(context).textTheme.displayLarge
              ?.copyWith(fontSize: 24.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 22.h),
        TextField(
          decoration: InputDecoration(
            fillColor: AppColors.backgroundColor,
            filled: true,
            hintText: 'Search for books, authors...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24.r),
            ),
          ),
        ),
      ],
    );
  }
}
