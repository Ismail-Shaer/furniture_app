import 'package:flutter/material.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryItem extends StatefulWidget {
  const CategoryItem({super.key});

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  int selectContainer = -1;

  @override
  Widget build(BuildContext context) {
    List<String> categories = ['Chairs', 'Cupboard', 'Tables', 'Lamps'];

    return SizedBox(
      height: 50,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppAssets.hDefault - 8),
        child: ListView.separated(

          separatorBuilder: (c, i) => Gap(15),
          itemCount: categories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            bool isSelected = index == selectContainer;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectContainer = index;
                });
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 400),
                width: 105,
                height: 40,
                decoration: BoxDecoration(
                  color:isSelected? Color(0xff416954):Color(0xffF2F2F2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    categories[index],
                    style: GoogleFonts.inter(
                      color: isSelected?Colors.white:Color(0xff416954),
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            );

          }),
      ),
    );
  }
}
