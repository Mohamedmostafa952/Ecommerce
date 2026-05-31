import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomLangOption extends StatelessWidget {
  const CustomLangOption({
    super.key,
    required this.title,
    required this.value,
    required this.selectedValue,
    required this.onRadioTab,
  });

  final String title;
  final int value;
  final int? selectedValue;
  final void Function(int?) onRadioTab;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: ColorsManager.greyF7,
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: REdgeInsets.only(left: 16),
        child: Row(
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            Spacer(),
            Radio<int>(
              activeColor: ColorsManager.purple,
              groupValue: selectedValue,
              onChanged: onRadioTab,
              value: value,
            ),
          ],
        ),
      ),
    );
  }
}
