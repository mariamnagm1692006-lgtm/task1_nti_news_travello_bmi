import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task1_nti_news_travello_bmi/travello/signup_screen.dart';
import 'package:task1_nti_news_travello_bmi/travello/widget/custom_text_field.dart';

import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Image.asset('assets/images/image_travello1.png'),
              SizedBox(height: 26),
              Text(
                "Welcome back",
                style: TextStyle(
                  color: Color(0xff252525),
                  fontSize: 36,
                  fontWeight: .w900,
                ),
              ),

              Text(
                "sign in to access your account",
                style: TextStyle(
                  color: Color(0xff252525),
                  fontSize: 14,
                  fontWeight: .normal,
                ),
              ),
              SizedBox(height: 80),
              CustomTextField(title: "Enter your email", icon: Icons.email),
              SizedBox(height: 12),
              CustomTextField(title: "Password", icon: Icons.visibility_off),
              SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(value: false, onChanged: (value) {}),
                  Text(
                    "Remember me",
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontWeight: .normal,
                      fontSize: 9,
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forget password ?",
                      style: TextStyle(
                        color: Color(0xffFF3951),
                        fontSize: 9,
                        fontWeight: .normal,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 200),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                },

                style: TextButton.styleFrom(
                  fixedSize: Size(350, 48),
                  side: BorderSide(color: Color(0xffFF3951)),
                  shape: RoundedRectangleBorder(borderRadius: .circular(10)),
                  backgroundColor: Color(0xffFF3951),
                ),
                child: Text(
                  "Next",
                  style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 20,
                    fontWeight: .w800,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(
                    "New member ?",
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontSize: 13,
                      fontWeight: .normal,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: Text(
                      "Register now",
                      style: TextStyle(
                        color: Color(0xffFF3951),
                        fontSize: 13,
                        fontWeight: .normal,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
