import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/signIn_screen.dart';
import 'package:food_delivery_app/services/support_widget.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "assets/images/signUp-image.png",
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: MediaQuery.of(context).size.height / 10),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 10.0),
                child: Text(
                  "Sign Up",
                  style: AppWidget.boldTextStyle(35, Colors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 10.0),
                child: Text(
                  "Welcome to Let's Cafe!",
                  style: AppWidget.boldTextStyle(25, Colors.black),
                ),
              ),
              SizedBox(height: 30.0),
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: 20.0, top: 30.0),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(60, 158, 158, 158),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.0),
                      topRight: Radius.circular(30.0),
                    ),
                  ),
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Full Name",
                        style: AppWidget.mediumTextStyle(
                          18,
                          const Color.fromARGB(255, 138, 138, 138),
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Container(
                        margin: EdgeInsets.only(right: 20.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: TextField(
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      Text(
                        "Email",
                        style: AppWidget.mediumTextStyle(
                          18,
                          const Color.fromARGB(255, 138, 138, 138),
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Container(
                        margin: EdgeInsets.only(right: 20.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: TextField(
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      Text(
                        "Password",
                        style: AppWidget.mediumTextStyle(
                          18,
                          const Color.fromARGB(255, 138, 138, 138),
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Container(
                        margin: EdgeInsets.only(right: 20.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: TextField(
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      Text(
                        "Phone Number",
                        style: AppWidget.mediumTextStyle(
                          18,
                          const Color.fromARGB(255, 138, 138, 138),
                        ),
                      ),
                      SizedBox(height: 8.0),
                      Container(
                        margin: EdgeInsets.only(right: 20.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: TextField(
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                      SizedBox(height: 30.0),
                      Container(
                        margin: EdgeInsets.only(left: 50.0, right: 70.0),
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
                                "SIGN UP",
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
                            "Already have an account? ",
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
                                  builder: (context) => SigninScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "Sign in",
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

