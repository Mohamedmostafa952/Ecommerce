import 'package:ecommerce/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class CustomPasswordTextField extends StatelessWidget {
  const CustomPasswordTextField({super.key, required this.text, required this.isVisible, required this.onTap});

  final String text;

  final bool isVisible;

  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      text: text,
      prefixIcon: Icon(Icons.lock),
      obscureText: isVisible,
      suffixIcon: IconButton(
        onPressed: onTap,
        icon: Icon(
          isVisible
              ? Icons.visibility_off
              : Icons.visibility,
        ),
      ),
    );
  }
}
