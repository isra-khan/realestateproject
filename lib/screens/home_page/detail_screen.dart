import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:realestateproject/utils/color_constraint.dart';
import 'package:realestateproject/utils/font_constraint.dart';
import 'package:realestateproject/widgets/custom_button.dart';
import 'package:realestateproject/widgets/custom_house_card.dart';
import 'package:realestateproject/widgets/custom_social_container.dart';

class DetailScreen extends StatefulWidget {
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final List<String> homeCategories = ['House', 'Apartment', 'Flat', 'Portion'];

  final List<String> imageUrls = [
    'assets/home_1.png',
    'assets/home_2.png',
    'assets/home_3.png',
    'assets/home_1.png',
  ];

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
              _buildHeader(),
              SizedBox(height: 20),
              _buildHouseCard(),
              SizedBox(height: 20),
              _buildTopSection(),
              SizedBox(height: 20),
              _buildDescriptionSection(),
              SizedBox(height: 20),
              _buildGallerySection(),
              SizedBox(height: 20),
              _buildPriceSection(),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Header Section
  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Detail",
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

  /// 🔹 House Card Section
  Widget _buildHouseCard() {
    return CustomHouseCard(
      isBookMark: true,
      imagePath: 'assets/house.png',
      title: 'Craftman House',
      address: '520 N Btoudry Ave, Los Angeles',
      beds: 4,
      baths: 4,
      garage: 1,
      bgColor: Colors.white,
      numberOfHouseColor: ColorConstraint.blueTextColor,
      headingColor: ColorConstraint.primaryColor,
      addressColor: ColorConstraint.primaryColor,
    );
  }

  /// 🔹 Owner Info Section
  Widget _buildTopSection() {
    return Row(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundImage: AssetImage('assets/user.png'),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Rebecca Tetha",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                "Owner Craftsman House",
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 90,
          child: CustomButton(
            prefixIcon: Icon(Icons.call, color: ColorConstraint.secondaryColor),
            bgColor: ColorConstraint.primaryColor,
            buttonText: 'Call',
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  /// 🔹 Property Description Section
  Widget _buildDescriptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 14,
              color: ColorConstraint.blueTextColor,
            ),
            children: [
              TextSpan(
                text:
                    "Completely redone in 2021. 4 bedrooms. 2 bathrooms. 1 garage. Amazing curb appeal and entertainment area with water views. Tons of built-ins & extras. ",
              ),
              TextSpan(
                text: "Read More",
                style: TextStyle(color: Colors.lightBlue),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 🔹 Gallery Section
  Widget _buildGallerySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Gallery",
          style: TextStyle(
            color: ColorConstraint.primaryColor,
            fontWeight: FontWeight.w700,
            fontSize: FontConstraint.normalText,
          ),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: imageUrls.map((url) {
            return Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(url, fit: BoxFit.cover),
            );
          }).toList(),
        ),
      ],
    );
  }

  /// 🔹 Price + Button Section
  Widget _buildPriceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Price",
          style: TextStyle(
            color: ColorConstraint.primaryColor,
            fontWeight: FontWeight.w700,
            fontSize: FontConstraint.normalSmallText,
          ),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "\$5,990,000",
              style: TextStyle(
                color: ColorConstraint.primaryColor,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 12),
            SizedBox(
              width: 120,
              child: CustomButton(
                bgColor: ColorConstraint.primaryColor,
                buttonText: 'BUY NOW',
                onPressed: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}
