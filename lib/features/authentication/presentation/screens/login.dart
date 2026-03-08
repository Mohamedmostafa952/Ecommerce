import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/routes_manager/routes.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/custom_text_form_field.dart';
import 'package:ecommerce/features/authentication/presentation/widgets/or_divider.dart';
import 'package:ecommerce/features/authentication/presentation/widgets/provider_login_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(flex: 1, child: Image.asset(ImagesManager.logo)),
          Expanded(
            flex: 4,
            child: Padding(
              padding: REdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Welcome Back!",
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Sign in to continue your shopping journey",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    CustomTextFormField(
                      text: "Email",
                      prefixIcon: Icon(Icons.email),
                    ),
                    CustomTextFormField(
                      text: "Password",
                      obscureText: isVisible,
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isVisible = !isVisible;
                          });
                        },
                        icon: Icon(
                          isVisible ? Icons.visibility_off : Icons.visibility,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forget Password?",
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    CustomElevatedButton(
                      text: "Login",
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          Routes.mainLayout,
                        );
                      },
                      padding: REdgeInsets.all(12),
                    ),
                    SizedBox(height: 20.h),
                    OrDivider(text: "Or"),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Expanded(
                          child: ProviderLoginButton(
                            text: "Google",
                            iconPath: SvgIconsManager.google,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: ProviderLoginButton(
                            text: "Apple",
                            iconPath: SvgIconsManager.apple,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(fontSize: 16.sp),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, Routes.signup);
                          },
                          style: TextButton.styleFrom(
                            padding: REdgeInsets.all(0),
                          ),
                          child: Text(
                            "Sign Up",
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: ColorsManager.purple,
                                  fontSize: 16.sp,
                                ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
