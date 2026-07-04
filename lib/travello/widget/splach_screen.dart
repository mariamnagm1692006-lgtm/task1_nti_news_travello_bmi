import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../login_screen.dart';

class SplachScreen extends StatefulWidget {
  const SplachScreen({super.key});

  @override
  State<SplachScreen> createState() => _SplachScreenState();
}

class _SplachScreenState extends State<SplachScreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>LoginScreen()));
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffff3951),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [

            Image.asset('assets/images/image_travello1.png'),
            SizedBox(height: 20,),
            Image.asset('assets/images/image_travello2.png')
          ],
        ),
      ),

    );
  }
}
