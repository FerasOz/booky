import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:book_shelf/core/dummy_data.dart';
import 'package:book_shelf/feature/my_library/presentation/widgets/empty_library_view.dart';
import 'package:book_shelf/feature/my_library/presentation/widgets/intro_and_add_button_widget.dart';
import 'package:book_shelf/feature/my_library/presentation/widgets/library_list_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyLibraryScreen extends StatelessWidget {
  const MyLibraryScreen({super.key});

  final List<String> _tabs = const ['Reading', 'Want to Read', 'Finished'];
  final int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final filteredBooks = libraryBooks.where((item) {
      final matchesTab = item.status == _tabs[_selectedTab];
      return matchesTab;
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IntroAndAddButtonWidget(),
                  SizedBox(height: 18.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_tabs.length, (index) {
                      final isSelected = _selectedTab == index;
                      return Padding(
                        padding: EdgeInsets.only(right: 8.w),
                        child: ChoiceChip(
                          label: Text(_tabs[index]),
                          showCheckmark: false,
                          selected: isSelected,
                          onSelected: (_) {},
                          selectedColor: AppColors.accentColor,
                          backgroundColor: AppColors.surfaceColor,
                          side: BorderSide.none,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : AppColors.mutedColor,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: filteredBooks.isEmpty
                  ? EmptyLibraryView(tabName: _tabs[_selectedTab])
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 20.h),
                      itemCount: filteredBooks.length,
                      separatorBuilder: (_, _) => SizedBox(height: 12.h),
                      itemBuilder: (context, index) =>
                          LibraryListCardWidget(item: filteredBooks[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
