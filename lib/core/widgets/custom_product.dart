import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/routes_manager/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomProduct extends StatefulWidget {
  const CustomProduct({
    super.key,
    required this.imagePath,
    required this.price,
    required this.title,
    this.priceAfterDiscount,
  });

  final String imagePath;
  final num price;
  final String title;
  final num? priceAfterDiscount;

  @override
  State<CustomProduct> createState() => _CustomProductState();
}

class _CustomProductState extends State<CustomProduct> {
  bool isFav = false;
  double? discountPercentage;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.priceAfterDiscount != null) {
      discountPercentage = ((widget.priceAfterDiscount! / widget.price) * 100) -100;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: (){
          Navigator.pushNamed(context, Routes.productDetails);
        },
        child: Container(
          decoration: BoxDecoration(
            color: ColorsManager.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 7)],
          ),
          padding: REdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                      child: AspectRatio(
                        aspectRatio: 1.167,
                        child: Image.asset(widget.imagePath, fit: BoxFit.contain),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isFav = !isFav;
                        });
                      },
                      icon: isFav
                          ? Icon(
                              Icons.favorite_outlined,
                              color: ColorsManager.purple,
                            )
                          : Icon(
                              Icons.favorite_outline,
                              color: ColorsManager.purple,
                            ),
                    ),
                    discountPercentage != null
                        ? Padding(
                            padding: REdgeInsets.all(8.0),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: ColorsManager.redFA,
                                ),
                                padding: REdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                child: Text(
                                  "${discountPercentage!.toInt()}%",
                                  style: Theme.of(context).textTheme.labelMedium!
                                      .copyWith(fontSize: 12.sp),
                                ),
                              ),
                            ),
                          )
                        : Container(),
                  ],
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.star_rounded, color: Colors.yellow, size: 18,),
                  SizedBox(width: 4.w,),
                  Text("4.8", style:  Theme.of(context).textTheme.titleSmall!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),),
                  SizedBox(width: 4.w,),
                  Text("(120)", style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 10.sp),)
                ],
              ),
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 8.0, vertical: 6),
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
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 8.0),
                child: widget.priceAfterDiscount != null
                    ? Row(
                        children: [
                          Text(
                            "\$${widget.priceAfterDiscount}",
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          SizedBox(width: 10.w,),
                          Text(
                            "\$${widget.price}",
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Text(
                            "\$${widget.price}",
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
