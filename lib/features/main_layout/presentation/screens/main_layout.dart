import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/features/main_layout/tabs/cart/presentation/screens/cart.dart';
import 'package:ecommerce/features/main_layout/tabs/explore/presentation/screens/products.dart';
import 'package:ecommerce/features/main_layout/tabs/favorite/presentation/screens/favorite.dart';
import 'package:ecommerce/features/main_layout/tabs/home/presentation/screens/home.dart';
import 'package:ecommerce/features/main_layout/tabs/profile/presentation/screens/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int currentIndex = 0;

  List<Widget> get tabs => [Home(), Products(), Cart(), Favorite(goToExplore: goToExplore,), Profile()];

  void goToExplore(){
    setState(() {
      currentIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (newIndex) {
          setState(() {
            currentIndex = newIndex;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 0
                  ? SvgIconsManager.selectedHomeIcon
                  : SvgIconsManager.unselectedHomeIcon,
            ),
            label: "home".tr(),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 1
                  ? SvgIconsManager.selectedSearchIcon
                  : SvgIconsManager.unselectedSearchIcon,
            ),
            label: "explore".tr(),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 2
                  ? SvgIconsManager.selectedCartIcon
                  : SvgIconsManager.unselectedCartIcon,
            ),
            label: "Cart".tr()
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 3
                  ? SvgIconsManager.selectedFavoriteIcon
                  : SvgIconsManager.unselectedFavoriteIcon,
            ),
            label: "fav".tr(),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              currentIndex == 4
                  ? SvgIconsManager.selectedProfileIcon
                  : SvgIconsManager.unselectedProfileIcon,
            ),
            label: "profile".tr(),
          ),
        ],
      ),
    );
  }


}
