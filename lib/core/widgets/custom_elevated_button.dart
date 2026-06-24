import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.text,
    this.textColor = ColorsManager.white,
    this.backgroundColor = ColorsManager.purple,
    required this.onPressed,
    this.elevation = 1, this.padding,
    this.content
  });

  final String? text;
  final Color textColor;
  final Color backgroundColor;
  final VoidCallback onPressed;
  final double elevation;
  final EdgeInsetsGeometry? padding;
  final Widget? content;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        elevation: elevation,
        padding: padding,
      ),
      child: content ?? Text(
            text!,
        style: Theme.of(
          context,
        ).textTheme.labelMedium!.copyWith(color: textColor),
      ),
    );
  }
}
