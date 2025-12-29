import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

final TextStyle headingStyle = GoogleFonts.lato(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  color: Get.theme.textTheme.bodyLarge?.color,
);
TextStyle get subHeadingStyle {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Get.isDarkMode ? Colors.grey[400] : Colors.grey,
    ),
  );
}

final TextStyle titleStyle = GoogleFonts.lato(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: Get.theme.textTheme.bodyLarge?.color,
);
