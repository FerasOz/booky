import 'package:book_shelf/core/dummy_data.dart';
import 'package:book_shelf/feature/discover/presentation/widgets/intro_and_search_widget.dart';
import 'package:book_shelf/feature/discover/presentation/widgets/popular_books_section_widget.dart';
import 'package:book_shelf/feature/discover/presentation/widgets/editor_pick_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DiscoverScreen extends StatelessWidget {
  DiscoverScreen({super.key});

  final List<BookModel> books = [
    BookModel(
      id: 1,
      bookName: 'Atomic Habits',
      imageUrl: 'https://images.12min.com/GmlV8Kg48eu--iKinYaVMhb_1Qc=/630x900/filters:format(jpg):quality(90)/https%3A%2F%2Fcdn.12min.com%2Fbooks%2Fbooks_new_cover_experiment%2F60792_60792-recapa.original.png%3F1789998225',
      author: 'James Clear',
    ),
    BookModel(
      id: 2,
      bookName: 'Clean Code',
      imageUrl: 'https://m.media-amazon.com/images/I/71nj3JM-igL._AC_UF894,1000_QL80_.jpg',
      author: 'Robert C. Martin',
    ),
    BookModel(
      id: 3,
      bookName: 'The Pragmatic Programmer',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKUyxNOkx2gPiJQtYzCyrYka7zj1Uryf6WrEoal0wLCw&s=10',
      author: 'Andrew Hunt and David Thomas',
    ),
    BookModel(
      id: 4,
      bookName: '1984',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNqZTdNANrKi3u3oZESVtDk1USZy0pHTYI4Fzam-rOgFIVc3_FXNyLfo0&s=10',
      author: 'George Orwell',
    ),
    BookModel(
      id: 5,
      bookName: 'Rich Dad Poor Dad',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_HJ-xLFe2GRE6ogWL96Q0qksyg0FffeiySjXONnnXgQ&s=10',
      author: 'Robert Kiyosaki',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IntroAndSearchWidget(),
                SizedBox(height: 22.h),
                EditorPickWidget(book: books[0]),
                SizedBox(height: 22.h),
                PopularBooksSectionWidget(books: books),
                SizedBox(height: 22.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
