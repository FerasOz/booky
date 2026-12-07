import 'package:book_shelf/app/cubit/app_cubit.dart';
import 'package:book_shelf/app/cubit/app_state.dart';
import 'package:book_shelf/app/ui/widgets/custom_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        AppCubit appCubit = context.read<AppCubit>();
        return Scaffold(
          body: IndexedStack(
            index: state.currentIndex,
            children: appCubit.screens,
          ),
          bottomNavigationBar: CustomBottomNav(
            currentIndex: state.currentIndex,
            onTap: (index) {
              appCubit.changeBottomNav(index);
            },
          ),
        );
      },
    );
  }
}
