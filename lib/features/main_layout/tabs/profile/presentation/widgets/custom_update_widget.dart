import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomUpdateWidget extends StatelessWidget {
  const CustomUpdateWidget({
    super.key,
    required this.child,
    required this.title,
    required this.icon,
  });

  final Widget child;
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Icon(icon, color: ColorsManager.purple),
              SizedBox(width: 6.w),
              Text(title, style: Theme.of(context).textTheme.displayMedium),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          decoration: BoxDecoration(
            color: ColorsManager.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 7)],
          ),
          padding: REdgeInsets.all(12),
          margin: REdgeInsets.symmetric(horizontal: 16),
          child: child,
        ),
        SizedBox(height: 20.h),
      ],
    );
  }
}
