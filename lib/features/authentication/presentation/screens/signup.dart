import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/routes_manager/routes.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Container(
            decoration: BoxDecoration(
              color: ColorsManager.lightGrey,
              borderRadius: BorderRadius.circular(24.r),
            ),
            padding: REdgeInsets.all(8),
            child: Icon(Icons.arrow_back_ios_new, size: 22),
          ),
        ),
        title: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                "Create Account",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: REdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Fill in your details to start shopping today",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 10.h),
            CustomTextFormField(
              text: "Full Name",
              prefixIcon: Icon(Icons.person),
            ),
            CustomTextFormField(text: "Email", prefixIcon: Icon(Icons.email)),
            CustomTextFormField(
              text: "Password",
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
            ),
            CustomTextFormField(
              text: "Re-Password",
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
                          text: "I agree to the ",
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        TextSpan(
                          text: "Terms of Service ",
                          style: Theme.of(context).textTheme.labelSmall!
                              .copyWith(decoration: TextDecoration.none),
                        ),
                        TextSpan(
                          text: "and ",
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        TextSpan(
                          text: "Privacy Policy",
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
              text: "Signup",
              padding: REdgeInsets.all(12),
              onPressed: () {
                Navigator.pushReplacementNamed(context, Routes.mainLayout);
              },
            ),
          ],
        ),
      ),
    );
  }
}
