import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Dots extends StatelessWidget {
  const Dots({super.key, required this.currentPage});

  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 4,
          backgroundColor: currentPage == 0
              ? ColorsManager.purple
              : ColorsManager.grey,
        ),
        SizedBox(width: 8.w),
        CircleAvatar(
          radius: 4,
          backgroundColor: currentPage == 1
              ? ColorsManager.purple
              : ColorsManager.grey,
        ),
        SizedBox(width: 8.w),
        CircleAvatar(
          radius: 4,
          backgroundColor: currentPage == 2
              ? ColorsManager.purple
              : ColorsManager.grey,
        ),
      ],
    );
  }
}
