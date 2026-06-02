import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/routes_manager/routes.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/features/main_layout/tabs/profile/presentation/widgets/custom_lang_option.dart';
import 'package:ecommerce/features/main_layout/tabs/profile/presentation/widgets/custom_profile_option.dart';
import 'package:ecommerce/providers/lang_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool isEnabled = false;
  late LangConfig langConfig;

  @override
  Widget build(BuildContext context) {
    langConfig = Provider.of<LangConfig>(context);

    return SafeArea(
      child: Center(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
          child: Column(
            children: [
              Image.asset(ImagesManager.profilePic),
              SizedBox(height: 8.h),
              Text(
                "Mohamed Mostafa",
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 4.h),
              Text(
                "mohamed@gmail.com",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 6.h),
              CustomProfileOption(
                onTap: () {
                  Navigator.pushNamed(context, Routes.editProfile);
                },
                title: "profile".tr(),
                leadingIcon: Icon(Icons.person),
              ),
              CustomProfileOption(
                title: "notification".tr(),
                leadingIcon: SvgPicture.asset(
                  SvgIconsManager.notificationIcon,
                  height: 20.h,
                  width: 20.w,
                  colorFilter: ColorFilter.mode(
                    ColorsManager.black,
                    BlendMode.srcIn,
                  ),
                ),
                trailing: Switch(
                  value: isEnabled,
                  activeThumbColor: ColorsManager.white,
                  inactiveThumbColor: ColorsManager.white,
                  activeTrackColor: ColorsManager.purple,
                  onChanged: (newValue) {
                    setState(() {
                      isEnabled = newValue;
                    });
                  },
                ),
              ),
              CustomProfileOption(
                onTap: showLangModalSheet,
                title: "language".tr(),
                leadingIcon: SvgPicture.asset(
                  SvgIconsManager.langIcon,
                  height: 20.h,
                  width: 20.w,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      langConfig.getLangValue(context) == 1
                          ? "english".tr()
                          : "arabic".tr(),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_forward_ios),
                  ],
                ),
              ),
              CustomProfileOption(
                onTap: () {},
                title: "aboutUs".tr(),
                leadingIcon: SvgPicture.asset(
                  SvgIconsManager.infoIcon,
                  height: 20.h,
                  width: 20.w,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showLangModalSheet() {
    int selectedValue = langConfig.getLangValue(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: BoxDecoration(
                color: ColorsManager.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
              ),
              margin: REdgeInsets.symmetric(horizontal: 8),
              padding: REdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "chooseLanguage".tr(),
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: 10.h),
                  CustomLangOption(
                    title: "english".tr(),
                    selectedValue: selectedValue,
                    value: 1,
                    onRadioTab: (value) {
                      setModalState(() {
                        selectedValue = value!;
                      });
                    },
                  ),
                  CustomLangOption(
                    title: "arabic".tr(),
                    selectedValue: selectedValue,
                    value: 2,
                    onRadioTab: (value) {
                      setModalState(() {
                        selectedValue = value!;
                      });
                    },
                  ),
                  SizedBox(height: 10.h),
                  CustomElevatedButton(
                    text: "save".tr(),
                    onPressed: () {
                      langConfig.changeLang(context, selectedValue);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
