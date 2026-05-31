import 'package:ecommerce/features/main_layout/tabs/home/presentation/widgets/ads_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdsPageView extends StatelessWidget {
  const AdsPageView({
    super.key,
    required this.pageController,
    required this.onPageChanged,
    required this.images,
  });

  final PageController pageController;
  final void Function(int)? onPageChanged;
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 143.h,
      child: PageView.builder(
        controller: pageController,
        itemCount: null, //infinity
        onPageChanged: onPageChanged,
        itemBuilder: (context, index) =>
            AdsWidget(currentIndex: index % images.length, adsImages: images),
      ),
    );
  }
}
