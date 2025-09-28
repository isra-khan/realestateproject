import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:realestateproject/utils/color_constraint.dart';

class CustomSocialContainer extends StatelessWidget {
  Icon? socialIcon;
  SvgPicture? picture;
  double? horizontalPadding;
  Color? bgColor;
  bool? isBorder = true;
  double? verticalPadding;
  CustomSocialContainer({
    this.socialIcon,
    this.picture,
    this.horizontalPadding,
    this.bgColor,
    this.verticalPadding,
    this.isBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: verticalPadding ?? 8,
        horizontal: horizontalPadding ?? 20,
      ),
      decoration: BoxDecoration(
        color: bgColor ?? Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: isBorder == true
            ? Border.all(color: ColorConstraint.borderColor)
            : Border.all(color: ColorConstraint.lightBlueColor),
      ),
      child: picture ?? socialIcon,
    );
  }
}
