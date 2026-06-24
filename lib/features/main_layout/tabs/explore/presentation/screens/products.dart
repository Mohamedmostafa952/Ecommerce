import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/core/widgets/custom_product.dart';
import 'package:ecommerce/core/widgets/custom_text_form_field.dart';
import 'package:ecommerce/features/main_layout/tabs/explore/widgets/category_tab.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  int selectedIndex = 0;

  List<String> categories = [
    "All",
    "T-shirts",
    "Jeans",
    "Shoes",
    "Joggers",
    "Jackets",
    "Hoodies",
    "Shorts",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 4),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 8.0),
                child: CustomTextFormField(
                  text: "search".tr(),
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: Icon(Icons.tune),
                ),
              ),
              SizedBox(height: 8.h),
              DefaultTabController(
                length: categories.length,
                child: TabBar(
                  indicatorColor: Colors.transparent,
                  dividerColor: Colors.transparent,
                  isScrollable: true,
                  labelPadding: REdgeInsets.symmetric(horizontal: 8),
                  tabAlignment: TabAlignment.start,
                  onTap: (newIndex) {
                    // on category tab clicked
                    setState(() {
                      selectedIndex = newIndex;
                    });
                  },
                  tabs: List.generate(
                    categories.length,
                    (index) => CategoryTab(
                      title: categories[index],
                      isCategoryClicked: selectedIndex == index,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemCount: 15,
                itemBuilder: (context, index) => CustomProduct(
                  imagePath: ImagesManager.product2,
                  price: 40,
                  title: "Nike Air Force",
                  priceAfterDiscount: 30,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
