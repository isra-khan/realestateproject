import 'package:flutter/material.dart';
import 'package:realestateproject/utils/color_constraint.dart';

class CustomButton extends StatelessWidget {
  String buttonText;
  void Function()? onPressed;
  Icon? prefixIcon;
  Color? bgColor;
  CustomButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.bgColor,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 38,
      child: ElevatedButton.icon(
        icon: prefixIcon,
        label: Text(
          buttonText,
          style: TextStyle(
            color: ColorConstraint.secondaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ButtonStyle(
          shadowColor: MaterialStateProperty.all(ColorConstraint.blueColor),
          backgroundColor: MaterialStateProperty.all(
            bgColor ?? ColorConstraint.blueColor,
          ),
        ),
        onPressed: onPressed,
      ),
    );
  }
}
