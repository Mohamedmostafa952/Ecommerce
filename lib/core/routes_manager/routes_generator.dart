import 'package:ecommerce/core/routes_manager/routes.dart';
import 'package:ecommerce/features/authentication/presentation/screens/login.dart';
import 'package:ecommerce/features/authentication/presentation/screens/signup.dart';
import 'package:ecommerce/features/main_layout/presentation/screens/main_layout.dart';
import 'package:ecommerce/features/main_layout/tabs/profile/presentation/screens/edit_profile.dart';
import 'package:ecommerce/features/onboarding/presentation/screens/onboarding.dart';
import 'package:ecommerce/features/product_details/presentation/screens/product_details.dart';
import 'package:flutter/material.dart';

class RoutesGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => Onboarding());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => Login());
      case Routes.signup:
        return MaterialPageRoute(builder: (_) => Signup());
      case Routes.mainLayout:
        return MaterialPageRoute(builder: (_) => MainLayout());
      case Routes.editProfile:
        return MaterialPageRoute(builder: (_) => EditProfile());
      case Routes.productDetails:
        return MaterialPageRoute(builder: (_) => ProductDetails());
      default:
        return undefinedRoute();
    }
  }

  static Route<dynamic> undefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(body: Center(child: Text("Undefined Route"))),
    );
  }
}
