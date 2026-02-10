import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeManager {
  static ThemeData light = ThemeData(
    scaffoldBackgroundColor: ColorsManager.white,
    textTheme: TextTheme(
      titleMedium: GoogleFonts.poppins(
        fontWeight: FontWeight.bold,
        fontSize: 20.sp,
        color: ColorsManager.black
      ),
      labelMedium: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          fontSize: 16.sp,
          color: ColorsManager.white
      ),
      bodyMedium: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
        color: ColorsManager.grey
      )
    )
  );
}