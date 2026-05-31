import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomProduct extends StatefulWidget {
  const CustomProduct({
    super.key,
    required this.imagePath,
    required this.price,
    required this.title,
  });

  final String imagePath;
  final String price;
  final String title;

  @override
  State<CustomProduct> createState() => _CustomProductState();
}

class _CustomProductState extends State<CustomProduct> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: ColorsManager.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 7)],
        ),
        padding: REdgeInsets.only(bottom: 8),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12.r),
                      topLeft: Radius.circular(12.r),
                    ),
                    child: Image.asset(widget.imagePath),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isFav = !isFav;
                      });
                    },
                    icon: isFav
                        ? Icon(
                            Icons.favorite_sharp,
                            color: ColorsManager.purple,
                          )
                        : Icon(
                            Icons.favorite_outline_rounded,
                            color: ColorsManager.white,
                          ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                widget.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "\$${widget.price}",
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                SizedBox(width: 40.w),
                Container(
                  decoration: BoxDecoration(
                    color: ColorsManager.purple,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: REdgeInsets.all(6),
                  child: Icon(Icons.add, color: ColorsManager.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
