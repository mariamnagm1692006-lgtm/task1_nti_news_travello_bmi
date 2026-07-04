

import 'package:flutter/material.dart';

import 'package:flutter/cupertino.dart';


import '../models/bmi_model.dart';
import 'home_screen.dart';


class ResultScreen extends StatelessWidget {
  ResultScreen({super.key});
  static String routeName='ResultScreen';

  @override
  Widget build(BuildContext context) {

    var arg=ModalRoute.of(context)?.settings.arguments as BmiModel;

    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: AppBar(
        elevation: 50,

        title: Text(
          'BMI Calculator',
          style: TextStyle(
            fontWeight: .w600,
            fontSize: 20,
            color: Color(0xffffffff),
          ),
        ),
        backgroundColor: Color(0xff1C2135),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              'Your Result',
              style: TextStyle(
                fontWeight: .w700,
                fontSize: 40,
                color: Color(0xffffffff),
              ),
            ),
            SizedBox(height: 25),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 35),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 60),
                    Text(
                      arg.resultBmi,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: .w700,
                        color:arg.categoryColor,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      arg.calculateBmi.toString(),
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: .w400,
                        color: Color(0xffffffff),
                      ),
                    ),
                    SizedBox(height: 60),
                    Text(
                      arg.healthAdvice,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: .w500,
                        color: Color(0xffffffff),
                      ),
                      textAlign: .center,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        onPressed: () {
          Navigator.of(context).pushNamed(HomeScreenBmi.routeName);
        },
        color: Color(0xff3D81E8),
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Text(
            'Re - Calculate',
            style: TextStyle(
              fontSize: 32,
              fontWeight: .w600,
              color: Color(0xffffffff),
            ),
          ),
        ),
      ),
    );
  }
}