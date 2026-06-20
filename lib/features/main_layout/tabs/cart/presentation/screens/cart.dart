import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:ecommerce/features/main_layout/tabs/cart/presentation/widgets/custom_cart_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Expanded(
            //     flex: 1,
            //     child: Image.asset(ImagesManager.bag)),
            // Expanded(
            //   flex: 2,
            //   child: Column(
            //     children: [
            //       Text(
            //         "Your cart is empty",
            //         style: Theme.of(context).textTheme.titleLarge,
            //         textAlign: TextAlign.center,
            //       ),
            //       SizedBox(height: 12.h,),
            //       Text(
            //         "Be inspired and discover something new in our latest arrivals",
            //         style: Theme.of(context).textTheme.bodyMedium,
            //         textAlign: TextAlign.center,
            //       ),
            //     ],
            //   ),
            // )
            CustomCartItem(),
            CustomCartItem(),
            CustomCartItem(),
          ],
        ),
      ),
    );
  }
}
