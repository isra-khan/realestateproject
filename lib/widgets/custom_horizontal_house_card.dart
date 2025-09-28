import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:realestateproject/utils/color_constraint.dart';
import 'package:realestateproject/utils/font_constraint.dart';

class CustomHorizontalHouseCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String address;
  final int beds;
  final int baths;
  final int garage;

  const CustomHorizontalHouseCard({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.address,
    required this.beds,
    required this.baths,
    required this.garage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115,
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: ColorConstraint.lightBlueColor, // Light blue background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // 🖼️ Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
            child: Image.asset(
              imagePath,
              height: double.infinity,
              width: 100,
              fit: BoxFit.fill,
            ),
          ),

          // 📄 Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: FontConstraint.normalSmallText,
                      color: ColorConstraint.blueTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    address,
                    style: TextStyle(
                      color: ColorConstraint.blueTextColor,
                      fontWeight: FontWeight.w400,
                      fontSize: FontConstraint.normalSmallText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      _featureIcon('assets/bed_empty.svg', '$beds Beds'),
                      const SizedBox(width: 4),
                      _featureIcon('assets/wash.svg', '$baths Baths'),
                      const SizedBox(width: 4),
                      _featureIcon('assets/car.svg', '$garage Garage'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureIcon(String iconPath, String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SvgPicture.asset(
          iconPath,
          width: 16,
          height: 16,
          color: ColorConstraint.iconColor, // Golden-yellow color
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            color: ColorConstraint.blueTextColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
