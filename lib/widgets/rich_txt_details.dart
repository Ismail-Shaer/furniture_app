import 'package:flutter/material.dart';
import 'package:furniture_app/utilities/app_assets.dart';
class RichTxtDetails extends StatelessWidget {
  const RichTxtDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppAssets.hDefault),
      child: Text.rich(
        TextSpan(
          style: TextStyle(
            color: Colors.grey[500],
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
          children: [
            TextSpan(
              text:
              " The simple and elegant shape makes it very\n suitable for those for you who like those of you\n who wants a minimalist room ",
            ),
            TextSpan(
              text: " Read More",
              style: TextStyle(
                color: Color(0xff2C4939),
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
