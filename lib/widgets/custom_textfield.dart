import 'package:flutter/material.dart';
import 'package:realestateproject/utils/color_constraint.dart';

class CustomTextfield extends StatelessWidget {
  Icon? prefixIcon;
  IconButton? suffixIcon;

  TextEditingController controller;
  bool? isVisible;

  CustomTextfield({
    this.suffixIcon,
    this.prefixIcon,
    required this.controller,
    this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isVisible ?? false,
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        enabledBorder: InputBorder.none,

        filled: true,
        fillColor: ColorConstraint.fillColor,
      ),
    );
  }
}
