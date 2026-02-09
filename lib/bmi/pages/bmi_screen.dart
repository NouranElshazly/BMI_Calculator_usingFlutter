import 'package:bmi_calc/bmi/widgets/gender.dart';
import 'package:bmi_calc/bmi/widgets/heightcard.dart';
import 'package:bmi_calc/bmi/widgets/weight.dart';
import 'package:bmi_calc/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:bmi_calc/bmi/pages/result_screen.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  int weight = 70;
  int age = 25;
  int height = 150;
  bool isFemale = true;

  void onHeightChanged(double value) {
    setState(() {
      height = value.toInt();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.inactiveCardColor,
        title: Center(
          child: const Text(
            'BMI Calculator',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          children: [
            // male and female
            genderMethod(),
            // height
            heightselection(),
            // weight and age
            weightandage(),
            // calculate button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                //CALC bmi
                double result = (weight / (height * height / 10000));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(result: result),
                  ),
                );
              },
              child: Text(
                'Calculate',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Expanded heightselection() {
    return Expanded(
      child: Row(
        children: [
          Heightcard(
            number: height,
            onclick: (number) {
              setState(() {
                height = number.toInt();
              });
            },
          ),
        ],
      ),
    );
  }

  Expanded genderMethod() {
    return Expanded(
      child: Row(
        spacing: 16,

        children: [
          Gender(
            icon: Icons.male,
            isSelected: !isFemale,
            text: 'Male',
            onclick: () {
              setState(() {
                isFemale = false;
              });
            },
          ),

          Gender(
            icon: Icons.female,
            isSelected: isFemale,
            text: 'Female',
            onclick: () {
              setState(() {
                isFemale = true;
              });
            },
          ),
        ],
      ),
    );
  }

  Expanded weightandage() {
    return Expanded(
      child: Row(
        spacing: 16,
        children: [
          Weight(
            text: 'Weight',
            number: weight,
            onIncrement: () {
              setState(() {
                weight++;
              });
            },
            onDecrement: () {
              if (weight > 0) {
                setState(() {
                  weight--;
                });
              }
            },
          ),
          Weight(
            text: 'Age',
            number: age,
            onIncrement: () {
              setState(() {
                age++;
              });
            },
            onDecrement: () {
              if (age > 0) {
                setState(() {
                  age--;
                });
              }
            },
          ),
        ],
      ),
    );
  }
}
