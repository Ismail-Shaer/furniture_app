import 'package:flutter/material.dart';
import 'package:furniture_app/utilities/app_assets.dart';
class CustomTopIcons extends StatelessWidget {
  const CustomTopIcons({super.key, required this.iconImg, required this.top, this.left, this.right,this.onTap});
    final String iconImg;
    final double top;
    final double? left;
    final double? right;
   final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return  Positioned(
      top:top,
      left: left,
      right: right,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Image.asset(iconImg),
        ),
      ),
    );
  }
}
