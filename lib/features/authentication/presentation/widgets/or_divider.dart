import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            margin: REdgeInsets.symmetric(horizontal: 24),
            height: 1.h,
            color: ColorsManager.greyA6,
          ),
        ),
        Text(text, style: Theme.of(context).textTheme.bodyMedium,),
        Expanded(
          child: Container(
            margin: REdgeInsets.symmetric(horizontal: 24),
            height: 1.h,
            color: ColorsManager.greyA6,
          ),
        ),
      ],
    );
  }
}
