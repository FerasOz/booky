import 'package:book_shelf/core/dummy_data.dart';
import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditorPickWidget extends StatelessWidget {
  const EditorPickWidget({super.key, required this.book});
  final BookModel book;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        color: AppColors.surfaceColor,
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                book.imageUrl,
                width: 120.w,
                height: 170.h,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "EDITOR'S PICK",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 12.sp,
                      color: AppColors.accentColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    book.bookName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Tiny changes, remarkable results.',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(color: AppColors.mutedColor),
                  ),
                  SizedBox(height: 8.h),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.r),
                      ),
                    ),
                    child: Text(
                      'View Details',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
