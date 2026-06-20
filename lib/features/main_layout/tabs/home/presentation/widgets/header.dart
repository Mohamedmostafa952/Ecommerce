import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Header extends StatelessWidget {
  const Header({super.key});



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            child: Image.asset(ImagesManager.profilePic),
          ),

          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "welcomeBack".tr(),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              Text(
                "Mohamed",
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
          Spacer(),
          Container(
            decoration: BoxDecoration(
              color: ColorsManager.whiteF8,
              shape: BoxShape.circle,
            ),
            padding: REdgeInsets.all(14),
            child: SvgPicture.asset(
              SvgIconsManager.notificationIcon,
              height: 20.h,
              width: 20.w,
            ),
          ),
        ],
      ),
    );
  }
}
