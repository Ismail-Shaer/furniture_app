import 'package:flutter/material.dart';
import 'package:furniture_app/utilities/app_assets.dart';
import 'package:furniture_app/widgets/custom_text.dart';
import 'package:gap/gap.dart';
class SellerItem extends StatelessWidget {
  const SellerItem({super.key, required this.imgUrl, required this.rate, required this.title, required this.subTitle, required this.price});
  final String imgUrl;
  final String rate;
  final String title;
  final String subTitle;
  final String price;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.4),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Gap(5),
                  Center(
                    child: Image.asset(
                      imgUrl,
                      width: 100,
                      height: 95,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Container(
                      width: 60,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Color(0xffFBE7A0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Icon(
                            Icons.star,
                            size: 15,
                            color: Color(0xffF9C200),
                          ),
                          Text(
                            rate,
                            style: TextStyle(
                              color: Color(0xffF9C200),
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(15),
            Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(15),
                CustomText(
                  title: title,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                Text(
                  subTitle,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[400],
                  ),
                ),
                Gap(20),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      title: "₹${price.toString()}",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    Gap(50),

                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Color(0xff416954),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Image.asset(
                          fit: BoxFit.cover,
                          AppAssets.iconPlus,
                          height: 25,
                          width: 25,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
