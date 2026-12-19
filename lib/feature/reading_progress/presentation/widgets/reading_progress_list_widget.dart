import 'package:book_shelf/core/dummy_data.dart';
import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReadingProgressListWidget extends StatelessWidget {
  const ReadingProgressListWidget({super.key, required this.books});

  final List<LibraryBook> books;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Currently Reading',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12.h),
        if (books.isEmpty)
          const _EmptyProgressWidget()
        else
          ...books.map(
            (book) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _ReadingProgressCardWidget(book: book),
            ),
          ),
      ],
    );
  }
}

class _ReadingProgressCardWidget extends StatelessWidget {
  const _ReadingProgressCardWidget({required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              book.book.imageUrl,
              width: 68.w,
              height: 96.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 68.w,
                height: 96.h,
                color: AppColors.primaryColor,
                child: const Icon(
                  Icons.menu_book_outlined,
                  color: AppColors.mutedColor,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.book.bookName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  book.book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontSize: 12.sp),
                ),
                SizedBox(height: 14.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progress',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontSize: 12.sp),
                    ),
                    Text(
                      '${(book.progress * 100).round()}%',
                      style: TextStyle(
                        color: AppColors.accentColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4.r),
                  child: LinearProgressIndicator(
                    value: book.progress,
                    minHeight: 6.h,
                    backgroundColor: AppColors.primaryColor,
                    valueColor: const AlwaysStoppedAnimation(
                      AppColors.accentColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyProgressWidget extends StatelessWidget {
  const _EmptyProgressWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Text(
        'No books are currently being read',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
