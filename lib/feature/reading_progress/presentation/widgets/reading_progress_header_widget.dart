import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReadingProgressHeaderWidget extends StatelessWidget {
  const ReadingProgressHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reading Progress',
          style: Theme.of(context).textTheme.displayLarge
              ?.copyWith(fontSize: 24.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4.h),
        Text(
          'Keep going with your current books',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}
