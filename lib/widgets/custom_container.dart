import 'package:flutter/material.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:gap/gap.dart';
class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key,required this.price});
  final String price;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 370,
        height: 60,
        decoration: BoxDecoration(
          color: Color(0xff2C4939),
          borderRadius: BorderRadius.circular(35),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Add to card",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Gap(5),
            Image.asset(AppAssets.line1, width: 5,height: 40,),
            Gap(5),
            Text(
              "₹${price}",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
