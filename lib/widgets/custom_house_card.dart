import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:realestateproject/routes/routes.dart';
import 'package:realestateproject/utils/color_constraint.dart';
import 'package:realestateproject/utils/font_constraint.dart';
import 'package:realestateproject/widgets/custom_social_container.dart';

class CustomHouseCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String address;
  final int beds;
  final int baths;
  final int garage;

  final Color textColor;
  final double borderRadius;
  Color? headingColor;
  Color? addressColor;
  Color? numberOfHouseColor;
  Color? bgColor;
  bool isBookMark;

  CustomHouseCard({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.address,
    required this.beds,
    required this.baths,
    required this.garage,

    this.textColor = Colors.black,
    this.borderRadius = 21.0,
    required this.headingColor,
    required this.addressColor,
    required this.numberOfHouseColor,
    required this.bgColor,
    this.isBookMark = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 370,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼️ Top Image
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius),
              topRight: Radius.circular(borderRadius),
            ),
            child: Image.asset(
              imagePath,
              height: 200,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),

          // 🏠 Content
          Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(borderRadius),
                bottomRight: Radius.circular(borderRadius),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title.toUpperCase(),
                          style: TextStyle(
                            color: headingColor,
                            fontWeight: FontWeight.bold,
                            fontSize: FontConstraint.normalText,
                          ),
                        ),
                        const SizedBox(height: 4),

                        Text(
                          address,
                          style: TextStyle(color: addressColor, fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                      ],
                    ),
                    isBookMark
                        ? GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, Routes.wishlist);
                            },
                            child: CustomSocialContainer(
                              bgColor: ColorConstraint.lightBlueColor,

                              horizontalPadding: 10,
                              picture: SvgPicture.asset('assets/bookmark.svg'),
                            ),
                          )
                        : Container(),
                  ],
                ),
                // Features row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildFeature(
                      'assets/bed_empty.svg',
                      '$beds Beds',
                      numberOfHouseColor!,
                    ),
                    _buildFeature(
                      'assets/wash.svg',
                      '$baths Baths',
                      numberOfHouseColor!,
                    ),
                    _buildFeature(
                      'assets/car.svg',
                      '$garage Garage',
                      numberOfHouseColor!,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(String iconPath, String label, Color textColor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SvgPicture.asset(iconPath, width: 20, height: 20),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: TextStyle(color: textColor, fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
