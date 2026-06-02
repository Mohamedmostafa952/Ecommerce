import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/extensions/string_valid.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/routes_manager/routes.dart';
import 'package:ecommerce/core/widgets/custom_appbar.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool isVisiblePassword = true;
  bool isVisibleRePassword = true;
  bool checkBoxValue = false;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController rePasswordController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    rePasswordController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(title: "createAccount".tr()),
      body: Padding(
        padding: REdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "fillInYourDetailsToStartShoppingToday".tr(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextFormField(
                        text: "firstName".tr(),
                        controller: firstNameController,
                        prefixIcon: Icon(Icons.person),
                        validator: (input) {
                          if (input == null || input.trim().isEmpty) {
                            return "firstNameIsRequired".tr();
                          }
                          if (!input.isValidString) {
                            return "lettersOnly".tr();
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: CustomTextFormField(
                        text: "lastName".tr(),
                        controller: lastNameController,
                        prefixIcon: Icon(Icons.person),
                        validator: (input) {
                          if (input == null || input.trim().isEmpty) {
                            return "lastNameIsRequired".tr();
                          }
                          if (!input.isValidString) {
                            return "lettersOnly".tr();
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                CustomTextFormField(
                  text: "email".tr(),
                  controller: emailController,
                  prefixIcon: Icon(Icons.email),
                  validator: (input) {
                    if (input == null || input.trim().isEmpty) {
                      return "emailIsRequired".tr();
                    }
                    if(!input.isValidEmail){
                      return "emailIsNotValid".tr();
                    }
                    return null;
                  },
                ),
                CustomTextFormField(
                  text: "password".tr(),
                  controller: passwordController,
                  prefixIcon: Icon(Icons.lock),
                  obscureText: isVisiblePassword,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isVisiblePassword = !isVisiblePassword;
                      });
                    },
                    icon: isVisiblePassword
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                  ),
                  validator: (input){
                    if(input == null || input.trim().isEmpty){
                      return "passwordIsRequired".tr();
                    }
                    if(!input.isValidPassword){
                      return "weakPassword".tr();
                    }
                    return null;
                  },
                ),
                CustomTextFormField(
                  text: "rePassword".tr(),
                  controller: rePasswordController,
                  prefixIcon: Icon(Icons.lock),
                  obscureText: isVisibleRePassword,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isVisibleRePassword = !isVisibleRePassword;
                      });
                    },
                    icon: isVisibleRePassword
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                  ),
                  validator: (input){
                    if(input == null || input.trim().isEmpty){
                      return "confirmYourPassword".tr();
                    }
                    if(input != passwordController.text){
                      return "passwordNotMatch".tr();
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Checkbox(
                      value: checkBoxValue,
                      onChanged: (newValue) {
                        setState(() {
                          checkBoxValue = newValue!;
                        });
                      },
                      activeColor: ColorsManager.purple,
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "iAgreeToThe".tr(),
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(fontWeight: FontWeight.w500),
                            ),
                            TextSpan(
                              text: "termsOfService".tr(),
                              style: Theme.of(context).textTheme.labelSmall!
                                  .copyWith(decoration: TextDecoration.none),
                            ),
                            TextSpan(
                              text: "and".tr(),
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(fontWeight: FontWeight.w500),
                            ),
                            TextSpan(
                              text: "privacyPolicy".tr(),
                              style: Theme.of(context).textTheme.labelSmall!
                                  .copyWith(decoration: TextDecoration.none),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                CustomElevatedButton(
                  text: "signup".tr(),
                  padding: REdgeInsets.all(12),
                  onPressed: signup,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  void signup(){
    if(!formKey.currentState!.validate()) return;
    if(!checkBoxValue) return;
    Navigator.pushReplacementNamed(context, Routes.login);
  }
}
