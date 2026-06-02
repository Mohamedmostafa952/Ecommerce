import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/widgets/custom_appbar.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/custom_text_form_field.dart';
import 'package:ecommerce/features/main_layout/tabs/profile/presentation/widgets/custom_password_text_field.dart';
import 'package:ecommerce/features/main_layout/tabs/profile/presentation/widgets/custom_update_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  bool isCurrentPasswordVisible = true;
  bool isCurrentNewPasswordVisible = true;
  bool isCurrentReNewPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(title: "editProfile".tr()),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomUpdateWidget(
              title: "email".tr(),
              icon: Icons.alternate_email,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "currentEmail".tr(),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    "mohamed@email.com",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "newEmail".tr(),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(fontSize: 16.sp),
                  ),
                  CustomTextFormField(
                    text: "enterYourNewEmail".tr(),
                    prefixIcon: Icon(Icons.email),
                  ),
                ],
              ),
            ),
            CustomUpdateWidget(
              title: "password".tr(),
              icon: Icons.key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "currentPassword".tr(),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(fontSize: 16.sp),
                  ),
                  CustomPasswordTextField(
                    text: "enterYourPassword".tr(),
                    onTap: () {
                      setState(() {
                        isCurrentPasswordVisible = !isCurrentPasswordVisible;
                      });
                    },

                    isVisible: isCurrentPasswordVisible,
                  ),
                  SizedBox(height: 6.h),
                  Container(
                    margin: REdgeInsets.symmetric(horizontal: 8),
                    height: 1.h,
                    color: ColorsManager.greyA6,
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    "newPassword".tr(),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(fontSize: 16.sp),
                  ),
                  CustomPasswordTextField(
                    text: "enterYourNewPassword".tr(),
                    onTap: () {
                      setState(() {
                        isCurrentNewPasswordVisible =
                            !isCurrentNewPasswordVisible;
                      });
                    },
                    isVisible: isCurrentNewPasswordVisible,
                  ),
                  Text(
                    "confirmNewPassword".tr(),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(fontSize: 16.sp),
                  ),
                  CustomPasswordTextField(
                    text: "confirmYourNewPassword".tr(),
                    onTap: () {
                      setState(() {
                        isCurrentReNewPasswordVisible =
                        !isCurrentReNewPasswordVisible;
                      });
                    },
                    isVisible: isCurrentReNewPasswordVisible,
                  ),
                ],
              ),
            ),
            Padding(
              padding: REdgeInsets.only(bottom: 8.0, left: 16, right: 16),
              child: CustomElevatedButton(text: "saveChanges".tr(), onPressed: (){}),
            )
          ],
        ),
      ),
    );
  }
}
