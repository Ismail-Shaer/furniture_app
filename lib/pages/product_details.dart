import 'package:flutter/material.dart';
import 'package:furniture_app/ui_model/food_details_args.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:furniture_app/widgets/custom_container.dart';
import 'package:furniture_app/widgets/custom_text.dart';
import 'package:furniture_app/widgets/custom_top_icons.dart';
import 'package:furniture_app/widgets/rich_txt_details.dart';
import 'package:gap/gap.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  // final String imgUrl;
  // final String rate;
  // final String title;
  // final String subTitle;
  // final String price;
  static const String routeName = "/product_details";

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int selectColor = 0;
  int count = 1;

  @override
  Widget build(BuildContext context) {
    final FoodDetailsArgs foodArgs =
        ModalRoute.of(context)!.settings.arguments as FoodDetailsArgs;
    double totalPrice =
        double.parse(foodArgs.price.replaceAll(RegExp(r'[^\d.]'), '')) * count;
    final List<String> imgs = [AppAssets.s1, AppAssets.s2, AppAssets.s3];
    final List<Color> contColor = [Colors.grey, Colors.red, Colors.brown];
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 420,
            color: Colors.grey.withOpacity(0.4),
            child: Stack(
              children: [
                CustomTopIcons(
                  iconImg: AppAssets.arrowBack,
                  top: 60,
                  left: 33,
                  onTap: () {
                    Navigator.of(context).pop<String>(foodArgs.title);
                  },
                ),
                CustomTopIcons(iconImg: AppAssets.iconLove, top: 60, right: 33),
                Positioned(
                  top: 100,
                  left: 80,
                  child: Image.asset(
                    foodArgs.imgUrl,
                    fit: BoxFit.cover,
                    width: 240,
                    height: 240,
                  ),
                ),
                Positioned(
                  top: 260,
                  left: 50,
                  child: Image.asset(
                    AppAssets.circle,
                    width: 300,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: 192,
                  top: 356,

                  child: buildArrowExpand(),
                ),
                Positioned(
                  top: 380,
                  left: 192,
                  child: Text(
                    "360°",
                    style: TextStyle(
                      color: Color(0xff416954),
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(15),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppAssets.hDefault,
                ),
                child: CustomText(
                  title: foodArgs.title,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff304E3E),
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppAssets.hDefault,
                ),
                child: buildContainerRate(foodArgs),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppAssets.hDefault),
            child: Text(
              foodArgs.subTitle,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.grey[400],
              ),
            ),
          ),
          Gap(7),
          RichTxtDetails(),
          buildRowImgs(imgs),
          buildRowColorCounter(contColor),
          Gap(40),
          CustomContainer(price: (totalPrice / 1000).toStringAsFixed(3)),

        ],
      ),
    );
  }

  Container buildArrowExpand() {
    return Container(
                  width: 33,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Image.asset(
                      AppAssets.arrowExpand,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
  }
  Container buildContainerRate(FoodDetailsArgs foodArgs) {
    return Container(
                width: 65,
                height: 25,
                decoration: BoxDecoration(
                  color: Color(0xffFBE7A0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.star, size: 18, color: Color(0xffF9C200)),
                    Text(
                      foodArgs.rate,
                      style: TextStyle(
                        color: Color(0xffF9C200),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
  }
  Padding buildRowColorCounter(List<Color> contColor) {
    return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppAssets.hDefault),
          child: Row(
            children: [
              CustomText(
                title: "Color",
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xff416954),
              ),
              Row(
                children: List.generate(contColor.length, (index) {
                  bool isSelected = selectColor == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectColor = index;
                      });
                    },
                    child: AnimatedContainer(
                      padding: EdgeInsets.all(3),

                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color:
                              isSelected
                                  ? contColor[index]
                                  : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: contColor[index],
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              Spacer(),
      buildContainerCounter(),

      ],
          ),
        );
  }
  Container buildContainerCounter() {
    return Container(
      width: 80,
      height: 30,
      decoration: BoxDecoration(
        color: Color(0xffCDCBCB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                count++;
              });
            },
            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.add,
                  weight: 15,
                  color: Color(0xff416954),
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              count.toString(),
              style: TextStyle(
                color: Color(0xff416954),
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                if (count > 1) {
                  count--;
                }
              });
            },
            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(
                  "assets/food_details/minus.png",
                  width: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Row buildRowImgs(List<String> imgs) {
    return Row(
      children: List.generate(
        imgs.length,
        (index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(
              imgs[index],
              width: 90,
              height: 90,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
