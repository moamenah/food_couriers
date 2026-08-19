import 'package:flutter/material.dart';
import 'package:home/Core/utils/AppRoutes.dart';
import 'package:home/Core/utils/app_theme.dart';
import 'package:home/OnboardingModel/login_screen/SignUpScreen.dart';

import 'OnboardingModel/login_screen/forget_password.dart';
import 'onboarding_screen.dart';
import 'splash_screen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.SplashScreen,
        routes:{
          AppRoutes.SplashScreen:(context)=>SplashScreen(),
          AppRoutes.OnboardingScreen:(context)=>OnboardingScreen(),
          AppRoutes.SignUpScreen:(context)=>SignUpScreen(),
          AppRoutes.ForgetPassword:(context)=>ForgetPassword(),

        }

    );
  }
}