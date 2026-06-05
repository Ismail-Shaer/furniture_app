import 'package:flutter/material.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:furniture_app/widgets/custom_text.dart';
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});
  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight+30);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: preferredSize.height,
      backgroundColor: Colors.white,
      title: Row(
        children: [
          CustomText(title: "Discover The Best\n Furniture.", fontSize: 23, fontWeight: FontWeight.w700,color: Color(0xff243B31),),
          const Spacer(),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: Image.asset(AppAssets.homePerson,),
          )
        ],
      ),

    );
  }


}
