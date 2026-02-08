import 'package:bmi_calc/core/colors.dart';
import 'package:flutter/material.dart';

class Gender extends StatelessWidget {
  const Gender({
    super.key,
    required this.icon,
    required this.text,
    required this.onclick,
    required this.isSelected,
  });

  final IconData icon;
  final String text;
  final Function() onclick;
  final bool isSelected;
  // Color get cardColor =>
  //     isSelected ? AppColors.activeCardColor : AppColors.inactiveCardColor;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onclick,
        child: Container(
          decoration: BoxDecoration(
            color: (isSelected)
                ? AppColors.activeCardColor
                : AppColors.inactiveCardColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 80, color: Colors.white),
              Text(text, style: TextStyle(fontSize: 18, color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
