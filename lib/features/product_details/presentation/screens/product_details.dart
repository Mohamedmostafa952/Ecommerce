import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/dots.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: false,
            pinned: false,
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
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.favorite_outline, color: ColorsManager.redEF),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: REdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 220.h,
                      child: PageView.builder(
                        onPageChanged: (currentIndex) {
                          setState(() {
                            selectedIndex = currentIndex;
                          });
                        },
                        itemCount: 4,
                        itemBuilder: (context, index) =>
                            Image.asset(ImagesManager.product2),
                      ),
                    ),
                    Padding(
                      padding: REdgeInsets.only(top: 8, bottom: 14),
                      child: Dots(currentPage: selectedIndex, length: 4),
                    ),
                    Text(
                      "Woman Shawl",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.yellow),
                        SizedBox(width: 6.w),
                        Text(
                          "4.8",
                          style: Theme.of(context).textTheme.displayMedium!
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          "   |  250 Reviews",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    SizedBox(height: 14.h),
                    Text(
                      "\$1000",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: ColorsManager.purple,
                      ),
                    ),
                    SizedBox(height: 14.h),
                    Text(
                      "Socks are highly comfort, stretchable and will manage moisture",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: 14.h),
                    Text(
                      "Brand",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Image.asset(
                        ImagesManager.adidas,
                        height: 50.h,
                        width: 50.w,
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Left: ",
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(fontWeight: FontWeight.w500),
                              ),
                              Text(
                                " 150",
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Sold: ",
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(fontWeight: FontWeight.w500),
                              ),
                              Text(
                                " 100",
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: REdgeInsets.symmetric(vertical: 10),
                      child: CustomElevatedButton(
                        content: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              color: ColorsManager.white,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              "Add to Cart",
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                          ],
                        ),
                        onPressed: () {},
                      ),
                    ),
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
