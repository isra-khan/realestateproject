import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:realestateproject/routes/routes.dart';
import 'package:realestateproject/utils/color_constraint.dart';
import 'package:realestateproject/utils/font_constraint.dart';
import 'package:realestateproject/widgets/custom_horizontal_house_card.dart';
import 'package:realestateproject/widgets/custom_house_card.dart';
import 'package:realestateproject/widgets/custom_hoverable_category_item.dart';
import 'package:realestateproject/widgets/custom_social_container.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> homeCategories = ['House', 'Apartment', 'Flat', 'Portion'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.secondaryColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              SizedBox(height: 20),
              _buildHeadline(),
              SizedBox(height: 20),
              _buildCategoryList(),
              SizedBox(height: 20),
              _buildBestForYouLabel(),
              SizedBox(height: 10),
              _buildBestForYouList(),
              SizedBox(height: 20),
              _buildNearbyLabel(),
              SizedBox(height: 10),
              _buildNearbyCard(),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget Methods ---

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Location",
              style: TextStyle(
                color: ColorConstraint.lightBlueColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              "Los Angeles, CA",
              style: TextStyle(
                color: ColorConstraint.primaryColor,
                fontWeight: FontWeight.w700,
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

  Widget _buildHeadline() {
    return Text(
      "Discover Best\nSuitable Property",
      style: TextStyle(
        color: ColorConstraint.primaryColor,
        fontSize: FontConstraint.headingFont,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: homeCategories.length,
        itemBuilder: (context, index) {
          return Row(
            children: [
              HoverableCategoryItem(label: homeCategories[index]),
              SizedBox(width: 10),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBestForYouLabel() {
    return Row(
      children: [
        Text(
          'Best for you',
          style: TextStyle(
            color: ColorConstraint.primaryColor,
            fontWeight: FontWeight.w600,
            fontSize: FontConstraint.normalText,
          ),
        ),
      ],
    );
  }

  Widget _buildBestForYouList() {
    return SizedBox(
      height: 295,
      child: ListView.builder(
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, Routes.detail);
              },
              child: CustomHouseCard(
                imagePath: 'assets/houseno_1.png',
                title: 'Craftman House',
                address: '520 N Btoudry Ave, Los Angeles',
                beds: 4,
                baths: 4,
                garage: 1,
                bgColor: ColorConstraint.primaryColor,
                textColor: Colors.black,
                numberOfHouseColor: ColorConstraint.secondaryColor.withOpacity(
                  0.2,
                ),
                headingColor: ColorConstraint.secondaryColor,
                addressColor: ColorConstraint.secondaryColor.withOpacity(0.2),
              ),
            ),
            SizedBox(width: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildNearbyLabel() {
    return Text(
      'Nearby your Location',
      style: TextStyle(
        color: ColorConstraint.primaryColor,
        fontWeight: FontWeight.bold,
        fontSize: FontConstraint.normalText,
      ),
    );
  }

  Widget _buildNearbyCard() {
    return CustomHorizontalHouseCard(
      imagePath: 'assets/horizontal_home.png',
      title: 'Ranch Home',
      address: '520 N Btoudry Ave Los Angeles',
      beds: 4,
      baths: 4,
      garage: 1,
    );
  }
}
