import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCartItem extends StatelessWidget {
  const CustomCartItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 8.0),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ColorsManager.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 7)],
        ),
        padding: REdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.asset(
                  ImagesManager.product,
                  height: 90.h,
                  width: 90.w,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Nike Air Jordan Retro High OG Limited Edition",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor: ColorsManager.greyFF,
                          foregroundColor: ColorsManager.redEF,
                        ),
                        icon: Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                  Text(
                    "Category",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$1000",
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: ColorsManager.lightPurple,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        padding: REdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: ColorsManager.purple,
                                shape: BoxShape.circle,
                              ),
                              padding: REdgeInsets.all(4),
                              child: InkWell(
                                onTap: () {},
                                child: Icon(
                                  Icons.remove,
                                  color: ColorsManager.white,
                                  size: 20,
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              "1",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall!
                                  .copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Container(
                              decoration: BoxDecoration(
                                color: ColorsManager.purple,
                                shape: BoxShape.circle,
                              ),
                              padding: REdgeInsets.all(4),
                              child: InkWell(
                                onTap: () {},
                                child: Icon(
                                  Icons.add,
                                  color: ColorsManager.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
