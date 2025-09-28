import 'package:flutter/material.dart';
import 'package:realestateproject/utils/color_constraint.dart';
import 'package:realestateproject/utils/font_constraint.dart';

class HoverableCategoryItem extends StatefulWidget {
  final String label;

  const HoverableCategoryItem({required this.label, super.key});

  @override
  State<HoverableCategoryItem> createState() => _HoverableCategoryItemState();
}

class _HoverableCategoryItemState extends State<HoverableCategoryItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: _isHovered
              ? ColorConstraint.primaryColor
              : ColorConstraint.lightPrimaryColor.withOpacity(0.1),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Text(
            widget.label,
            style: TextStyle(
              color: _isHovered
                  ? ColorConstraint.lightBlueColor.withOpacity(0.1)
                  : ColorConstraint.primaryColor,
              fontWeight: FontWeight.w400,
              fontSize: FontConstraint.normalText,
            ),
          ),
        ),
      ),
    );
  }
}
