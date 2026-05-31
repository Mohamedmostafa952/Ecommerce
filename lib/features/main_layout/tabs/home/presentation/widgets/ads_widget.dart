import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdsWidget extends StatelessWidget {
  const AdsWidget({
    super.key,
    required this.currentIndex,
    required this.adsImages,
  });

  final int currentIndex;
  final List<String> adsImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Image.asset(
          adsImages[currentIndex],
        ),
      ),
    );
  }
}
