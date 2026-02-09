import 'package:bmi_calc/core/colors.dart';
// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// BMI Category	BMI Range
// Underweight	Below 18.5
// Healthy	18.5 – 24.9
// Overweight	25.0 – 29.9
// Obesity	30.0 or above
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});
  final double result;
  String getStatus() {
    if (result < 18.5) {
      return 'Underweight';
    } else if (result <= 24.9) {
      return 'Healthy';
    } else if (result <= 29.9) {
      return 'Overweight';
    } else {
      return 'Obesity';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.inactiveCardColor,
        title: Text(
          'BMI Result',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        spacing: 16,
        children: [
          Row(
            children: [
              Text(
                'Your Result:',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.activeCardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      getStatus(),
                      style: TextStyle(fontSize: 22, color: Colors.green),
                    ),
                    Text(
                      result.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'You have a ${getStatus()} body weight.  ',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: const Size(double.infinity, 60),
              ),
              child: Text(
                'Re-Calculate',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
