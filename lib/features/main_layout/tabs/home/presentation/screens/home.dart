import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/constants_manager.dart';
import 'package:ecommerce/core/widgets/custom_product.dart';
import 'package:ecommerce/core/widgets/custom_text_form_field.dart';
import 'package:ecommerce/core/widgets/dots.dart';
import 'package:ecommerce/features/main_layout/tabs/home/presentation/widgets/ads_page_view.dart';
import 'package:ecommerce/features/main_layout/tabs/home/presentation/widgets/header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> adsImages = ConstantsManager.adsImages;
  int currentIndex = 0;
  late Timer timer;
  final PageController pageController = PageController();
  bool isFav = false;

  void startImageSwitching() {
    timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      pageController.nextPage(
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startImageSwitching();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    timer.cancel();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8.0,
              ),
              child: CustomTextFormField(
                text: "search".tr(),
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.tune),
              ),
            ),
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 16.0),
              child: AdsPageView(
                pageController: pageController,
                images: adsImages,
                onPageChanged: (newIndex) {
                  setState(() {
                    currentIndex = newIndex % adsImages.length;
                  });
                },
              ),
            ),
            Padding(
              padding: REdgeInsets.symmetric(vertical: 12.0),
              child: Dots(currentPage: currentIndex),
            ),
            SizedBox(height: 8.h),
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "mostRecent".tr(),
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),
            SizedBox(height: 8.h),
            SizedBox(
              height: 215.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                itemBuilder: (context, index) => SizedBox(
                  width: 180.w,
                  child: CustomProduct(
                    imagePath: ImagesManager.product3,
                    price: 2000,
                    title: "Nike Air Force",
                    priceAfterDiscount: 1000,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Brands".tr(),
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),
            SizedBox(
              height: 180.h,
              child: GridView.builder(
                scrollDirection: Axis.horizontal,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: 20,
                itemBuilder: (context, index) => Container(
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: Image.asset(ImagesManager.adidas),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}