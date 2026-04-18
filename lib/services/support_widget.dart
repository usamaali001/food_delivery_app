import "package:flutter/widgets.dart";

class AppWidget {
  static TextStyle boldTextStyle(double size, Color color) {
    return TextStyle(
      color: color,
      fontSize: size,
      fontFamily: "SofiSansBold",
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle mediumTextStyle(double size, Color color) {
    return TextStyle(
      color: color,
      fontSize: size,
      fontFamily: "SofiSansMedium",
      fontWeight: FontWeight.w500,
    );
  }
}
