import 'package:flutter/material.dart';
import 'package:furniture_app/models/product_model.dart';
import 'package:furniture_app/pages/product_details.dart';
import 'package:furniture_app/ui_model/food_details_args.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:furniture_app/widgets/category_item.dart';
import 'package:furniture_app/widgets/chair_item.dart';
import 'package:furniture_app/widgets/custom_app_bar.dart';
import 'package:furniture_app/widgets/custom_text.dart';
import 'package:furniture_app/widgets/search_home.dart';
import 'package:furniture_app/widgets/seller_item.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String routeName = '/home-page';

  @override
  State<HomePage> createState() => _HomePageState();
}

List<String> categories = ['Chairs', 'Cupboard', 'Tables', 'Lamps'];

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(6),
          SearchHome(),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppAssets.hDefault),
            child: CustomText(
              title: "Categories",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xff416954),
            ),
          ),
          Gap(12),
          CategoryItem(),
          Gap(12),
          SizedBox(
            height: 340,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final item = chairs[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      ProductDetails.routeName,
                      arguments: FoodDetailsArgs(
                        imgUrl: item.imgUrl,
                        rate: item.rate,
                        title: item.title,
                        subTitle: item.subTitle,
                        price: item.price,
                      ),
                    );
                  },
                  child: ChairItem(
                    imgUrl: item.imgUrl,
                    rate: item.rate,
                    title: item.title,
                    subTitle: item.subTitle,
                    price: item.price,
                  ),
                );
              },
              separatorBuilder: (context, index) => Gap(15),
              itemCount: chairs.length,
            ),
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppAssets.hDefault),
            child: CustomText(
              title: "Best Seller",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xff416954),
            ),
          ),

          ////////seller item
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final item = chairs[index];
                return SellerItem(
                  imgUrl: item.imgUrl,
                  rate: item.rate,
                  title: item.title,
                  subTitle: item.subTitle,
                  price: item.price,
                );
              },
              separatorBuilder: (context, index) => Gap(15),
              itemCount: chairs.length,
            ),
          ),
        ],
      ),
    );
  }
}
