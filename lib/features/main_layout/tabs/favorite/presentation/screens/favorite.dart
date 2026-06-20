import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/features/main_layout/tabs/favorite/presentation/widgets/custom_fav_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Favorite extends StatelessWidget {
  const Favorite({super.key, required this.goToExplore});

  final VoidCallback goToExplore;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(flex: 1, child: Image.asset(ImagesManager.heart)),

          Expanded(
            flex: 2,
            child: Padding(
              padding: REdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    "Your Favorites is empty".tr(),
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "Save your favorite items so you don't lose sight of them and for easy shopping later".tr(),
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20.h,),
                  CustomElevatedButton(text: "Get Inspired".tr(), onPressed: goToExplore)
                ],
              ),
            ),
          ),

          // CustomFavItem()
        ],
      ),
    );
  }
}
