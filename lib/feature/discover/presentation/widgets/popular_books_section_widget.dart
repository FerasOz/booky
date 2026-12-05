import 'package:book_shelf/core/dummy_data.dart';
import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:book_shelf/feature/discover/presentation/widgets/book_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopularBooksSectionWidget extends StatelessWidget {
  const PopularBooksSectionWidget({super.key, required this.books});

  final List<BookModel> books;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Popular Books",
              style: Theme.of(context).textTheme.displayLarge
                  ?.copyWith(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'See all ->',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: AppColors.accentColor),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 230.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            separatorBuilder: (context, index) => SizedBox(width: 16.w),
            itemBuilder: (context, index) => BookItemWidget(book: books[index]),
          ),
        ),
      ],
    );
  }
}
