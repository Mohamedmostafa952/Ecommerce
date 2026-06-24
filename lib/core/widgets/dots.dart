import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Dots extends StatelessWidget {
  const Dots({super.key, required this.currentPage, this.length = 3});

  final int currentPage;
  final int length;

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
        SizedBox(width: 8.w),
        length != 3
            ? CircleAvatar(
              radius: 4,
              backgroundColor: currentPage == 3
                  ? ColorsManager.purple
                  : ColorsManager.grey,
            )
            : Container(),
      ],
    );
  }
}
