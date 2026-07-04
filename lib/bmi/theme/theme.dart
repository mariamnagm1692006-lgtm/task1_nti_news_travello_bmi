import 'package:flutter/material.dart';

abstract class ThemeApp {
  static ThemeData get dark => ThemeData(
    scaffoldBackgroundColor: Color(0xff1C2135),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xff1C2135),
      elevation: 50,
      iconTheme: IconThemeData(color: Color(0xffffffff)),
      titleTextStyle: TextStyle(
        fontWeight: .w600,
        fontSize: 20,
        color: Color(0xffffffff),
      ),
    ),
    primaryColor: const Color(0xff333244),
    secondaryHeaderColor: Color(0xff333244),
    cardColor: const Color(0xff24263B),

    dividerColor: Color(0xffffffff),
    splashColor: Color(0xff3D81E8),

    textTheme: TextTheme(
      bodyLarge: TextStyle(
        fontWeight: .bold,
        fontSize: 40,
        color: Color(0xffffffff),
      ),
      bodyMedium: TextStyle(
        fontSize: 32,
        fontWeight: .w600,
        color: Color(0xffffffff),
      ),
      bodySmall: TextStyle(
        fontSize: 20,
        fontWeight: .w400,
        color: Color(0xff8B8C9E),
      ),
      displayLarge: TextStyle(
        fontSize: 16,
        fontWeight: .w500,
        color: Color(0xffffffff),
      ),
    ),
  );

  static ThemeData get light => ThemeData(
    scaffoldBackgroundColor: Color(0xffF8F9FA),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xffF8F9FA),
      elevation: 50,
      iconTheme: IconThemeData(color: Color(0xff2D3436)),
      titleTextStyle: TextStyle(
        fontWeight: .w600,
        fontSize: 20,
        color: Color(0xff2D3436),
      ),
    ),
    primaryColor: Color(0xffF1F3F5),
    secondaryHeaderColor: Color(0xff24263B),
    cardColor: Color(0xffffffff),

    dividerColor: Color(0xffffffff),

    splashColor: Color(0xff3D81E8),

    textTheme: TextTheme(
      bodyLarge: TextStyle(
        fontWeight: .bold,
        fontSize: 40,
        color: Color(0xff1C2135),
      ),
      bodyMedium: TextStyle(
        fontSize: 32,
        fontWeight: .w600,
        color: Color(0xff2D3436),
      ),
      bodySmall: TextStyle(
        fontSize: 20,
        fontWeight: .w400,
        color: Color(0xff1C2135),
      ),
      displayLarge: TextStyle(
        fontSize: 16,
        fontWeight: .w500,
        color: Color(0xff2D3436),
      ),
    ),
  );
}
