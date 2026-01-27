import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_connect/app/app_theme.dart';
import 'package:go_connect/features/auth/view/login_screen.dart';
import 'package:go_connect/features/auth/view/signup_screen.dart';

import 'package:go_connect/features/auth/view/splash_screen.dart';
import 'package:go_connect/features/home/view/home_screen.dart';
import 'package:go_connect/features/main_navigation/view/main_navigation_bar.dart';

void
main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const MyApp(),
  );
}

class MyApp
    extends
        StatelessWidget {
  const MyApp({
    super.key,
  });
  
  @override
  Widget build(
    BuildContext context,
  ) {
    return ScreenUtilInit(
      designSize: const Size(
        375,
        812,
      ), // base UI size
      minTextAdapt: true,
      splitScreenMode: true,
      builder:
          (
            context,
            child,
          ) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.darkTheme,
             home:
             // SignupPage()
             MainNavigationScreen(),
             

             // home: const SplashPage(),
              // routes: {
              //   '/home':
              //       (
              //         context,
              //       ) => HomeScreen(), // <- define the route here
              //},
            );
          },
    );
  }
}
