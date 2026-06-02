import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/resources/constants_manager.dart';
import 'package:ecommerce/core/routes_manager/routes.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/dots.dart';
import 'package:ecommerce/features/onboarding/presentation/widgets/onboarding_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  int currentPage = 0;
  late PageController pageController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    pageController = PageController(initialPage: currentPage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Padding(
            padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Column(
              children: [
                Expanded(
                  flex: 6,
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: (newIndex) {
                      setState(() {
                        currentPage = newIndex;
                      });
                    },
                    itemBuilder: (_, index) => OnboardingBody(
                      onboardingDm: ConstantsManager.onboardingItems[index],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Dots(currentPage: currentPage),
                      SizedBox(height: 20.h),
                      CustomElevatedButton(
                        text: "next".tr(),
                        onPressed: () {
                          if (currentPage <
                              ConstantsManager.onboardingItems.length - 1) {
                            pageController.nextPage(
                              duration: Duration(seconds: 1),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            Navigator.pushReplacementNamed(
                              context,
                              Routes.login,
                            );
                          }
                        },
                      ),
                      SizedBox(height: 10.h),
                      CustomElevatedButton(
                        text: "skip".tr(),
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, Routes.login);
                        },
                        backgroundColor: ColorsManager.white,
                        textColor: ColorsManager.grey,
                        elevation: 0,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
