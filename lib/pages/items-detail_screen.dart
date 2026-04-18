import 'package:flutter/material.dart';
import 'package:food_delivery_app/services/support_widget.dart';

class ItemsDetailPage extends StatefulWidget {
  const ItemsDetailPage({super.key});

  @override
  State<ItemsDetailPage> createState() => _ItemsDetailPageState();
}

class _ItemsDetailPageState extends State<ItemsDetailPage> {
  bool cheese = false, garlicSauce = false, ketchup = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              "assets/images/cheesy_wings-image.png",
              height: MediaQuery.of(context).size.height / 3,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20.0),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Cheesy Wings",
                        style: AppWidget.boldTextStyle(24.0, Colors.black),
                      ),
                      Text(
                        "\$9.99",
                        style: AppWidget.boldTextStyle(20.0, Color(0xFFFF8A42)),
                      ),
                    ],
                  ),
                  Text(
                    "Served with Garlic Sauce, cheese \nand ketchup.",
                    style: AppWidget.mediumTextStyle(16.0, Colors.black54),
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      Icon(Icons.star, color: Color(0xffFBBC04), size: 30.0),
                      SizedBox(width: 8.0),
                      Text(
                        "4.8",
                        style: AppWidget.mediumTextStyle(18.0, Colors.black87),
                      ),
                      SizedBox(width: 8.0),
                      Text(
                        "(200+ Reviews)",
                        style: AppWidget.mediumTextStyle(18.0, Colors.black54),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      Icon(
                        Icons.delivery_dining_sharp,
                        color: Color(0xFFFF8A42),
                        size: 30.0,
                      ),
                      SizedBox(width: 6.0),
                      Text(
                        "Free",
                        style: AppWidget.boldTextStyle(18.0, Colors.black87),
                      ),
                      SizedBox(width: 12.0),
                      Icon(Icons.alarm, color: Color(0xFFFF8A42), size: 30.0),
                      SizedBox(width: 6.0),
                      Text(
                        "20 min",
                        style: AppWidget.boldTextStyle(18.0, Colors.black87),
                      ),
                      SizedBox(width: 16.0),
                      Material(
                        elevation: 5.0,
                        borderRadius: BorderRadius.circular(60.0),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 4.0,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFFF8A42),
                            borderRadius: BorderRadius.circular(60.0),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.remove, color: Colors.white),
                              SizedBox(width: 15.0),
                              Text(
                                "02",
                                style: AppWidget.boldTextStyle(
                                  22.0,
                                  Colors.white,
                                ),
                              ),
                              SizedBox(width: 15.0),

                              Icon(Icons.add, color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.0),
            Container(
              padding: EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                top: 10.0,
                bottom: 10.0,
              ),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Select flavour options",
                    style: AppWidget.boldTextStyle(18.0, Colors.black87),
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/cheese-image.png",
                        height: 60.0,
                        width: 60.0,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: 10.0),
                      Text(
                        "Extra Cheese",
                        style: AppWidget.mediumTextStyle(18.0, Colors.black),
                      ),
                      Spacer(),
                      Text(
                        "+\$1.00",
                        style: AppWidget.mediumTextStyle(16.0, Colors.black54),
                      ),
                      Checkbox(
                        activeColor: Color(0xFFFF8A42),
                        value: cheese,
                        onChanged: (value) {
                          setState(() {
                            cheese = value!;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/garlic_sauce.png",
                        height: 60.0,
                        width: 60.0,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: 10.0),
                      Text(
                        "Extra Sauce",
                        style: AppWidget.mediumTextStyle(18.0, Colors.black),
                      ),
                      Spacer(),
                      Text(
                        "+\$1.00",
                        style: AppWidget.mediumTextStyle(16.0, Colors.black54),
                      ),
                      Checkbox(
                        activeColor: Color(0xFFFF8A42),
                        value: garlicSauce,
                        onChanged: (value) {
                          setState(() {
                            garlicSauce = value!;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/ketchup.png",
                        height: 60.0,
                        width: 60.0,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(width: 10.0),
                      Text(
                        "Extra Ketchup",
                        style: AppWidget.mediumTextStyle(18.0, Colors.black),
                      ),
                      Spacer(),
                      Text(
                        "+\$1.00",
                        style: AppWidget.mediumTextStyle(16.0, Colors.black54),
                      ),
                      Checkbox(
                        activeColor: Color(0xFFFF8A42),
                        value: ketchup,
                        onChanged: (value) {
                          setState(() {
                            ketchup = value!;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Container(
                    height: 50.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFFF8A42),
                      borderRadius: BorderRadius.circular(60.0),
                    ),
                    width: MediaQuery.of(context).size.width,
                    child: Center(
                      child: Text(
                        "Next",
                        style: AppWidget.mediumTextStyle(20.0, Colors.white),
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

