import 'package:flutter/material.dart';
import 'package:furniture_app/pages/home_page.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(40),
          Image.asset(
            AppAssets.onboarding,
            height: size.height * 0.6,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Gap(30),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppAssets.hDefault),
            child: Text("Enjoy Your Online\n Shopping.",
            style:GoogleFonts.inter(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Color(0xff243B31),
            ) ,),
          ),
          Gap(20),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppAssets.hDefault),
            child: Text("Browser through all categories and shop the best furniture for your dream house",
              style:GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xff676767),
              ) ,),
          ),
          Gap(30),
          Center(
            child: GestureDetector(
              onTap: ()=>Navigator.pushReplacementNamed(context, HomePage.routeName),
              child: Container(
                height: 70,
                width: 370,
                decoration: BoxDecoration(
                  color: Color(0xff243B31),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Text("Get Started",
                    style:GoogleFonts.inter(
                      textStyle:  Theme.of(context).textTheme.titleLarge,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    ) ,),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
