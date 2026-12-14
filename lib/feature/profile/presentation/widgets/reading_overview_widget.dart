import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReadingOverviewWidget extends StatelessWidget {
  const ReadingOverviewWidget({
    super.key,
    required this.totalBooks,
    required this.readingBooks,
    required this.finishedBooks,
  });

  final int totalBooks;
  final int readingBooks;
  final int finishedBooks;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reading Overview',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(
              child: _ReadingStatWidget(count: totalBooks, label: 'My Books'),
            ),
            Expanded(
              child: _ReadingStatWidget(count: readingBooks, label: 'Reading'),
            ),
            Expanded(
              child: _ReadingStatWidget(
                count: finishedBooks,
                label: 'Finished',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ReadingStatWidget extends StatelessWidget {
  const _ReadingStatWidget({required this.count, required this.label});

  final int count;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$count',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: AppColors.accentColor,
            fontSize: 26.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontSize: 13.sp),
        ),
      ],
    );
  }
}
