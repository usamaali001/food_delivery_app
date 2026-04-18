import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/signUp_screen.dart';
import 'package:food_delivery_app/services/support_widget.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "assets/images/signUp-image.png",
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: MediaQuery.of(context).size.height / 8),
              Padding(
                padding: EdgeInsets.only(left: 20.0),
                child: Text(
                  "Login",
                  style: AppWidget.boldTextStyle(35, Colors.black),
                ),
              ),
              SizedBox(height: 30.0),
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(top: 30.0, left: 20.0, right: 20.0),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(60, 158, 158, 158),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.0),
                      topRight: Radius.circular(30.0),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Email",
                        style: AppWidget.mediumTextStyle(18, Colors.grey),
                      ),
                      SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Password",
                        style: AppWidget.mediumTextStyle(18, Colors.grey),
                      ),
                      SizedBox(height: 8),

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30.0),
                      Container(
                        margin: EdgeInsets.only(left: 60.0, right: 60.0),
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(60.0),
                          child: Container(
                            height: 60.0,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(244, 234, 109, 26),
                              borderRadius: BorderRadius.circular(60.0),
                            ),
                            width: MediaQuery.of(context).size.width,
                            child: Center(
                              child: Text(
                                "SIGN IN",
                                style: AppWidget.boldTextStyle(
                                  22.0,
                                  Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account? ",
                            style: AppWidget.mediumTextStyle(
                              18.0,
                              Colors.black,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignupScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "Sign up",
                              style: AppWidget.boldTextStyle(
                                20.0,
                                Color.fromARGB(255, 234, 109, 26),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

