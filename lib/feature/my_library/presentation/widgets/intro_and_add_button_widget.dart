import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IntroAndAddButtonWidget extends StatelessWidget {
  const IntroAndAddButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Library',
              style: Theme.of(context).textTheme.displayLarge
                  ?.copyWith(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.r),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          'Your personal reading collection',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}
