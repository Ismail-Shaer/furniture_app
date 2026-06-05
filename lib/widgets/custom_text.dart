import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.title, required this.fontSize, required this.fontWeight, this.color});
    final String title;
    final double fontSize;
    final FontWeight fontWeight;
    final Color? color;
  @override
  Widget build(BuildContext context) {
    return Text(title,style: GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color??Colors.black
    ),);
  }
}
