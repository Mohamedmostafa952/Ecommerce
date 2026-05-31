import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({
    super.key,
    required this.title,
    required this.imagePath,
    required this.isCategoryClicked,
  });

  final String title;
  final String imagePath;
  final bool isCategoryClicked;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: REdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(
              color: isCategoryClicked
                  ? ColorsManager.black
                  : ColorsManager.white,
            ),
            shape: BoxShape.circle,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40.r),
            child: CircleAvatar(radius: 30.r, child: Image.asset(imagePath)),
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          title,
          style: isCategoryClicked
              ? Theme.of(
                  context,
                ).textTheme.bodySmall!.copyWith(color: ColorsManager.black)
              : Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
