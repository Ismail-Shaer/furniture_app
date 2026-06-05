import 'package:flutter/material.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
class SearchHome extends StatelessWidget {
  const SearchHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 360,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey, width: 1.7),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppAssets.hDefault - 10,
          ),
          child: Row(
            children: [
              Image.asset("assets/home_page/search_icon.png", width: 25),
              Gap(10),
              Text(
                "Search for furniture",
                style: GoogleFonts.inter(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              Image.asset(
                "assets/home_page/line 1.png",
                width: 30,
                height: 30,
              ),
              Image.asset(
                "assets/home_page/settings_icon.png",
                width: 25,
                height: 25,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
