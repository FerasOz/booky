import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReadingProgressSummaryWidget extends StatelessWidget {
  const ReadingProgressSummaryWidget({
    super.key,
    required this.readingBooksCount,
    required this.averageProgress,
  });

  final int readingBooksCount;
  final double averageProgress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SummaryItemWidget(
              value: '$readingBooksCount',
              label: 'Reading now',
            ),
          ),
          Container(
            width: 1.w,
            height: 40.h,
            color: AppColors.mutedColor.withValues(alpha: 0.25),
          ),
          Expanded(
            child: _SummaryItemWidget(
              value: '${(averageProgress * 100).round()}%',
              label: 'Average progress',
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItemWidget extends StatelessWidget {
  const _SummaryItemWidget({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: AppColors.accentColor,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontSize: 12.sp),
        ),
      ],
    );
  }
}
