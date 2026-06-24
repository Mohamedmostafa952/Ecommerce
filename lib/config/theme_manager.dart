import 'package:ecommerce/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeManager {
  static ThemeData light = ThemeData(
    scaffoldBackgroundColor: ColorsManager.white,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.white,
      centerTitle: true,
    ),
    textTheme: TextTheme(
      titleMedium: GoogleFonts.poppins(
        fontWeight: FontWeight.bold,
        fontSize: 20.sp,
        color: ColorsManager.black,
      ),
      titleLarge: GoogleFonts.poppins(
        fontWeight: FontWeight.bold,
        fontSize: 24.sp,
        color: ColorsManager.black,
      ),
      labelMedium: GoogleFonts.poppins(
        fontWeight: FontWeight.w500,
        fontSize: 18.sp,
        color: ColorsManager.white,
      ),
      labelSmall: GoogleFonts.poppins(
        decoration: TextDecoration.underline,
        fontWeight: FontWeight.w500,
        fontSize: 14.sp,
        color: ColorsManager.purple,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontWeight: FontWeight.w500,
        fontSize: 18.sp,
        color: ColorsManager.grey,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 16.sp,
        color: ColorsManager.black,
      ),
      bodySmall: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
        color: ColorsManager.grey,
      ),
      titleSmall: GoogleFonts.poppins(
        fontWeight: FontWeight.w300,
        fontSize: 14.sp,
        color: ColorsManager.black,
      ),
      displaySmall: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 16.sp,
        color: ColorsManager.purple,
      ),
      displayMedium: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 18.sp,
        color: ColorsManager.black,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 16.sp,
        color: ColorsManager.grey,
        textStyle: TextStyle(decoration: TextDecoration.lineThrough)
      ),
      labelLarge: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
        color: ColorsManager.white
      ),
      bodyLarge: GoogleFonts.poppins(
        fontWeight: FontWeight.w500,
        fontSize: 18.sp,
        color: ColorsManager.purple,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: ColorsManager.grey,
      labelStyle: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
        color: ColorsManager.grey,
      ),
      fillColor: ColorsManager.greyF6,
      filled: true,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: ColorsManager.greyF6),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: ColorsManager.greyF6),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: ColorsManager.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: ColorsManager.red),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(color: ColorsManager.black),
        ),
        padding: REdgeInsets.all(12),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorsManager.whiteF8,
      type: BottomNavigationBarType.fixed,

      selectedLabelStyle: GoogleFonts.poppins(
        fontWeight: FontWeight.w500,
        fontSize: 12.sp,
        color: ColorsManager.purple,
      ),
      unselectedLabelStyle: GoogleFonts.poppins(
        fontWeight: FontWeight.w500,
        fontSize: 12.sp,
        color: ColorsManager.purple,
      ),
    ),
  );
}
