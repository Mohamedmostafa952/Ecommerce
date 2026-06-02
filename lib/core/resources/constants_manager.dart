import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/features/onboarding/dm/onboarding_dm.dart';

class ConstantsManager {
  static List<OnboardingDm> onboardingItems = [
    OnboardingDm(
      imagePath: ImagesManager.onboarding1,
      title: "Discover your style".tr(),
      bodyText:
          "shop the latest trend from your favorite brands and stay ahead of the fashion game".tr(),
    ),OnboardingDm(
      imagePath: ImagesManager.onboarding2,
      title: "Step Into Your Style".tr(),
      bodyText:
          "Find stylish, high-quality shoes designed for modern living. Discover premium brands and walk confidently in every step".tr(),
    ),OnboardingDm(
      imagePath: ImagesManager.onboarding3,
      title: "Find What Fits You".tr(),
      bodyText:
          "Explore diverse collections, colors, and styles—all in one place. Shop freely and create your own fashion statement".tr(),
    ),
  ];
  static const List<String> adsImages = [
    ImagesManager.carouselSlider1,
    ImagesManager.carouselSlider2,
    ImagesManager.carouselSlider3,
  ];
}
