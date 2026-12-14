import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PreferencesSectionWidget extends StatelessWidget {
  const PreferencesSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preferences',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12.h),
        Material(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(16.r),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: const [
              _PreferenceTileWidget(
                icon: Icons.dark_mode_outlined,
                title: 'Theme',
                value: 'System',
              ),
              _PreferenceTileWidget(
                icon: Icons.language,
                title: 'Language',
                value: 'English',
              ),
              _PreferenceTileWidget(
                icon: Icons.info_outline,
                title: 'About Booky',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PreferenceTileWidget extends StatelessWidget {
  const _PreferenceTileWidget({
    required this.icon,
    required this.title,
    this.value,
  });

  final IconData icon;
  final String title;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {},
      leading: Icon(icon, color: AppColors.accentColor),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: Colors.white, fontSize: 14.sp),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null) ...[
            Text(
              value!,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontSize: 13.sp),
            ),
            SizedBox(width: 8.w),
          ],
          Icon(Icons.chevron_right, color: AppColors.mutedColor, size: 20.sp),
        ],
      ),
    );
  }
}
