import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:realestateproject/utils/color_constraint.dart';
import 'package:realestateproject/utils/font_constraint.dart';
import 'package:realestateproject/widgets/custom_house_card.dart';
import 'package:realestateproject/widgets/custom_social_container.dart';

class WishListScreen extends StatefulWidget {
  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.secondaryColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 20),

              _buildHouseCard('assets/houseno_1.png'),
              SizedBox(height: 20),
              _buildHouseCard('assets/houseno_2.png'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Wishlist",
              style: TextStyle(
                color: ColorConstraint.primaryColor,
                fontWeight: FontWeight.w700,
                fontSize: FontConstraint.headingFont,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: CustomSocialContainer(
            verticalPadding: 20,
            bgColor: ColorConstraint.lightBlueColor,
            horizontalPadding: 20,
            picture: SvgPicture.asset('assets/arrow_back.svg'),
          ),
        ),
      ],
    );
  }

  Widget _buildHouseCard(String imgPath) {
    return CustomHouseCard(
      imagePath: imgPath,
      isBookMark: true,
      title: 'Craftman House',
      address: '520 N Btoudry Ave, Los Angeles',
      beds: 4,
      baths: 4,
      garage: 1,
      bgColor: ColorConstraint.primaryColor,
      textColor: Colors.black,
      numberOfHouseColor: ColorConstraint.secondaryColor.withOpacity(0.2),
      headingColor: ColorConstraint.secondaryColor,
      addressColor: ColorConstraint.secondaryColor.withOpacity(0.2),
    );
  }
}
