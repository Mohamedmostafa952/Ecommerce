import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget{
  const CustomAppbar({super.key, required this.title});

  @override
  Size get preferredSize => Size.fromHeight(55.h);


  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Container(
          decoration: BoxDecoration(
            color: ColorsManager.greyF7,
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
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
