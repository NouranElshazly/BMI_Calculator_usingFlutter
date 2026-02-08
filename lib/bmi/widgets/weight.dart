import 'package:bmi_calc/core/colors.dart';
import 'package:flutter/material.dart';

class Weight extends StatelessWidget {
  const Weight({
    super.key,
    required this.text,
    required this.number,
    required this.onIncrement,
    required this.onDecrement,
  });

  final String text;
  final int number;
  final Function() onIncrement;
  final Function() onDecrement;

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
            Text(text, style: TextStyle(fontSize: 18, color: Colors.white)),
            Text(
              '$number',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.grayColor,
                    shape: CircleBorder(),
                  ),
                  icon: Icon(Icons.add, size: 20, color: Colors.white),
                  onPressed: onIncrement,
                ),
                SizedBox(width: 8),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.grayColor,
                    shape: CircleBorder(),
                  ),
                  icon: Icon(Icons.remove, size: 20, color: Colors.white),
                  onPressed: onDecrement,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
