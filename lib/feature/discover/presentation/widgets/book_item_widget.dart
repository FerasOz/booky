import 'package:book_shelf/core/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookItemWidget extends StatelessWidget {
  const BookItemWidget({super.key, required this.book});

  final BookModel book;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.network(
            book.imageUrl,
            fit: BoxFit.cover,
            width: 120.w,
            height: 180.h,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          book.bookName,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: Colors.white, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
