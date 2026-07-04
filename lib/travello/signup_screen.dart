import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:task1_nti_news_travello_bmi/travello/widget/custom_text_field.dart';

import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              Image.asset('assets/images/image_travello1.png'),
              SizedBox(height: 26),
              Text(
                "Get Started",
                style: TextStyle(
                  color: Color(0xff252525),
                  fontSize: 36,
                  fontWeight: .w900,
                ),
              ),

              Text(
                "by creating a free account.",
                style: TextStyle(
                  color: Color(0xff252525),
                  fontSize: 14,
                  fontWeight: .normal,
                ),
              ),
              SizedBox(height: 40),
              CustomTextField(title: "Full name", icon: Icons.person),
              SizedBox(height: 10),
              CustomTextField(title: "Valid email", icon: Icons.email),
              SizedBox(height: 10),
              CustomTextField(title: "Phone number", icon: Icons.phone),
              SizedBox(height: 10),
              CustomTextField(
                title: "Strong password",
                icon: Icons.visibility_off,
              ),

              SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(value: false, onChanged: (value) {}),
                  Text(
                    "By checking the box you agree to our",
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontWeight: .normal,
                      fontSize: 9,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: Text(
                      " Terms",
                      style: TextStyle(
                        color: Color(0xffFF3951),
                        fontSize: 9,
                        fontWeight: .normal,
                      ),
                    ),
                  ),
                  Text(
                    "and",
                    style: TextStyle(
                      color: Color(0xff000000),
                      fontWeight: .normal,
                      fontSize: 9,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: Text(
                      " Conditions",
                      style: TextStyle(
                        color: Color(0xffFF3951),
                        fontSize: 9,
                        fontWeight: .normal,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 120),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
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
              SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(
                    "Already a member? ",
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
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Login in",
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
