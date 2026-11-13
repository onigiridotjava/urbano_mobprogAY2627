import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/Home_Screen.dart';
import 'screens/NewsFeed_Screen.dart';
void main() => runApp(const UrbanoFacebook());

class UrbanoFacebook extends StatelessWidget {
  const UrbanoFacebook({super. key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
    designSize: const Size(412, 715),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (_, child) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Facebook Replication',
        initialRoute: '/home',
        routes: {
          '/newsfeed': (context) => const NewsFeed_Screen(),
          '/home': (context) => const Home_Screen(),
          },
        );
      },
    );
  }
}