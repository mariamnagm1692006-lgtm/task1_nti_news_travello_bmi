import 'package:flutter/material.dart';
import 'package:task1_nti_news_travello_bmi/travello/widget/splach_screen.dart';

import 'bmi/screens/home_screen.dart';
import 'bmi/screens/result_screen.dart';
import 'bmi/theme/theme.dart';
import 'news/news_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, value, child) => MaterialApp(
        theme: ThemeApp.light,
        darkTheme: ThemeApp.dark,
        themeMode: value,

        initialRoute: HomeScreenBmi.routeName,
        routes: {
          HomeScreenBmi.routeName: (context) => HomeScreenBmi(),
          ResultScreen.routeName: (context) => ResultScreen(),
        },
      ),
    );
  }
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home:NewsScreen() ,
//     );
//   }
// }

