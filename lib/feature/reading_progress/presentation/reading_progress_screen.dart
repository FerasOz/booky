import 'package:book_shelf/core/dummy_data.dart';
import 'package:book_shelf/feature/reading_progress/presentation/widgets/reading_progress_header_widget.dart';
import 'package:book_shelf/feature/reading_progress/presentation/widgets/reading_progress_summary_widget.dart';
import 'package:book_shelf/feature/reading_progress/presentation/widgets/reading_progress_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReadingProgressScreen extends StatelessWidget {
  const ReadingProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final readingBooks = libraryBooks
        .where((book) => book.status == 'Reading')
        .toList();
    final averageProgress = readingBooks.isEmpty
        ? 0.0
        : readingBooks.fold<double>(0, (total, book) => total + book.progress) /
              readingBooks.length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ReadingProgressHeaderWidget(),
              SizedBox(height: 20.h),
              ReadingProgressSummaryWidget(
                readingBooksCount: readingBooks.length,
                averageProgress: averageProgress,
              ),
              SizedBox(height: 24.h),
              ReadingProgressListWidget(books: readingBooks),
            ],
          ),
        ),
      ),
    );
  }
}
