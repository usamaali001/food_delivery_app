import 'package:flutter/material.dart';
import 'package:food_delivery_app/pages/signIn_screen.dart';
import 'package:food_delivery_app/services/support_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Image.asset(
              "assets/images/splash-image.png",
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 4.5,
                left: 20.0,
                right: 20.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome to",
                    style: AppWidget.boldTextStyle(50.0, Colors.black),
                  ),
                  Text(
                    "Let's Cafe",
                    style: AppWidget.boldTextStyle(
                      50.0,
                      Color.fromARGB(255, 240, 84, 12),
                    ),
                  ),
                  Text(
                    "Your favourite food delivered hot & fresh",
                    style: AppWidget.boldTextStyle(20.0, Colors.black),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height / 3),
                  Divider(color: Colors.black),
                  Center(
                    child: Text(
                      "Sign in with",
                      style: AppWidget.mediumTextStyle(18.0, Colors.black),
                    ),
                  ),
                  SizedBox(height: 20.0),
                  Container(
                    margin: EdgeInsets.only(left: 20.0, right: 20.0),
                    height: 60.0,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(42, 255, 255, 255),
                      border: Border.all(color: Colors.black, width: 2.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Stay with email or phone",
                            style: AppWidget.mediumTextStyle(
                              20.0,
                              Colors.black,
                            ),
                          ),
                          SizedBox(height: 20.0),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SigninScreen(),
                                ),
                              );
                            },
                            child: Center(
                              child: Text(
                                "Already have an account? Sign in",
                                style: AppWidget.mediumTextStyle(
                                  18.0,
                                  Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

