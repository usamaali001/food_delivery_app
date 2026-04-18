import 'package:flutter/material.dart';
import 'package:food_delivery_app/services/support_widget.dart';

const ImageProvider _avatarImage = AssetImage('assets/images/avatar-image.png');
const ImageProvider friesImage = AssetImage('assets/images/fries-image.png');
const ImageProvider wingsImage = AssetImage('assets/images/wings-image.png');

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Color backgroundColor = const Color(0xFFF2EEEE);
  final Color locationColor = const Color(0xFFF1B295);
  final Color searchTextColor = const Color(0xFFBCBCBC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18.0,
              vertical: 14.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "LOCATION",
                            style: AppWidget.boldTextStyle(17, locationColor),
                          ),
                          SizedBox(height: 4.0),
                          Text(
                            "46 Larkow, London",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppWidget.boldTextStyle(17, Colors.black87),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.0),
                    Container(
                      width: 54.0,
                      height: 54.0,
                      padding: EdgeInsets.all(3.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFFFD45B), Color(0xFFFF8A42)],
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image(image: _avatarImage, fit: BoxFit.cover),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18.0),
                Container(
                  key: const ValueKey('home-search-bar'),
                  height: 54.0,
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 16.0,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.black54, size: 24.0),
                      SizedBox(width: 12.0),
                      Text(
                        "Search Restaurant",
                        style: AppWidget.mediumTextStyle(16, searchTextColor),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.0),
                SizedBox(
                  height: 180.0,
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildFoodCard(
                          key: const ValueKey('home-food-card-1'),
                          image: friesImage,
                          imageAlignment: Alignment.bottomCenter,
                          title: "French Fries",
                          subTitle: "Crispy and golden",
                        ),
                      ),
                      SizedBox(width: 15.0),
                      Expanded(
                        child: _buildFoodCard(
                          key: const ValueKey('home-food-card-2'),
                          image: wingsImage,
                          imageAlignment: Alignment.centerRight,
                          title: "Chicken Wings",
                          subTitle: "Spicy and delicious",
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.0),
                Text(
                  "Restaurants near you",
                  style: AppWidget.boldTextStyle(18, Colors.black87),
                ),
                SizedBox(height: 10.0),
                Container(
                  height: 250.0,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/garlic_fries-image.png",
                                height: 150,
                                width: 250,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Cheesy Garlic Fries",
                                    style: AppWidget.boldTextStyle(
                                      20,
                                      Colors.black87,
                                    ),
                                  ),
                                  Text(
                                    "Let's Cafe by Tehzeeb",
                                    style: AppWidget.boldTextStyle(
                                      16,
                                      Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 5.0),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.alarm,
                                        size: 16,
                                        color: Color(0xFFFF8A42),
                                      ),
                                      SizedBox(width: 2.0),
                                      Text(
                                        " 20-30 mins",
                                        style: AppWidget.mediumTextStyle(
                                          14,
                                          Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 20.0),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/broast-image.png",
                                height: 150,
                                width: 250,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Arabic Broast",
                                    style: AppWidget.boldTextStyle(
                                      20,
                                      Colors.black87,
                                    ),
                                  ),
                                  Text(
                                    "Let's Cafe by Tehzeeb",
                                    style: AppWidget.boldTextStyle(
                                      16,
                                      Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 5.0),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.alarm,
                                        size: 16,
                                        color: Color(0xFFFF8A42),
                                      ),
                                      SizedBox(width: 2.0),
                                      Text(
                                        " 20-30 mins",
                                        style: AppWidget.mediumTextStyle(
                                          14,
                                          Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.0),
                Text(
                  "Popular Restaurants",
                  style: AppWidget.boldTextStyle(18, Colors.black87),
                ),
                SizedBox(height: 10.0),
                Container(
                  height: 250.0,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/cheesy_wings-image.png",
                                height: 150,
                                width: 250,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Cheesy Wings",
                                    style: AppWidget.boldTextStyle(
                                      20,
                                      Colors.black87,
                                    ),
                                  ),
                                  Text(
                                    "Let's Cafe by Tehzeeb",
                                    style: AppWidget.boldTextStyle(
                                      16,
                                      Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 5.0),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.alarm,
                                        size: 16,
                                        color: Color(0xFFFF8A42),
                                      ),
                                      SizedBox(width: 2.0),
                                      Text(
                                        " 20-30 mins",
                                        style: AppWidget.mediumTextStyle(
                                          14,
                                          Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 20.0),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/images/nuggets-image.png",
                                height: 150,
                                width: 250,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Crispy Nuggets",
                                    style: AppWidget.boldTextStyle(
                                      20,
                                      Colors.black87,
                                    ),
                                  ),
                                  Text(
                                    "Let's Cafe by Tehzeeb",
                                    style: AppWidget.boldTextStyle(
                                      16,
                                      Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 5.0),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.alarm,
                                        size: 16,
                                        color: Color(0xFFFF8A42),
                                      ),
                                      SizedBox(width: 2.0),
                                      Text(
                                        " 20-30 mins",
                                        style: AppWidget.mediumTextStyle(
                                          14,
                                          Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFoodCard({
    required Key key,
    required ImageProvider image,
    required Alignment imageAlignment,
    required String title,
    required String subTitle,
  }) {
    return Container(
      key: key,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22.0),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18.0,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.0),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image(
                image: image,
                fit: BoxFit.cover,
                alignment: imageAlignment,
              ),
            ),
            Positioned(
              left: 4,
              top: 10,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppWidget.boldTextStyle(18, Colors.black87),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subTitle,
                      style: AppWidget.mediumTextStyle(13, Colors.black54),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

