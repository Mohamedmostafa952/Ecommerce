import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomProfileOption extends StatelessWidget {
  const CustomProfileOption({
    super.key,
    this.onTap,
    required this.title,
    required this.leadingIcon,
    this.trailing,
  });

  final void Function()? onTap;
  final String title;
  final Widget leadingIcon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(vertical: 10.0),
      child: Container(
        decoration: BoxDecoration(
          color: ColorsManager.greyF7,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: ListTile(
          onTap: onTap,
          leading: leadingIcon,
          title: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w600),
          ),
          trailing: trailing ?? Icon(Icons.arrow_forward_ios),
          iconColor: ColorsManager.black,
        ),
      ),
    );
  }
}
