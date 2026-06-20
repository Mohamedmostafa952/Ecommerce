import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({
    super.key,
    required this.title,
    required this.isCategoryClicked,
  });

  final String title;
  final bool isCategoryClicked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isCategoryClicked
              ? ColorsManager.purple
              : ColorsManager.greyF6,
        ),
        color: isCategoryClicked? ColorsManager.purple : ColorsManager.white
      ),
      child: Text(
        title,
        style: isCategoryClicked
            ? Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(color: ColorsManager.white)
            : Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(color: ColorsManager.black),
      ),
    );
  }
}
