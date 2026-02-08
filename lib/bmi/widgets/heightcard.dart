import 'package:bmi_calc/core/colors.dart';
import 'package:flutter/material.dart';

class Heightcard extends StatelessWidget {
  const Heightcard({super.key, required this.number, required this.onclick});

  final int number;
  final Function(double) onclick;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.activeCardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Height', style: TextStyle(fontSize: 18, color: Colors.black)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '$number',
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Text('cm', style: TextStyle(fontSize: 18, color: Colors.white)),
              ],
            ),
            Slider(
              value: number.toDouble(),
              min: 100,
              max: 220,
              thumbColor: AppColors.primaryColor,
              activeColor: AppColors.primaryColor,
              onChanged: onclick,
            ),
          ],
        ),
      ),
    );
  }
}
