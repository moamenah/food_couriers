import 'package:flutter/material.dart';
import 'package:home/Core/utils/AppRoutes.dart';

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
      initialRoute: AppRoutes.SplashScreen,
        routes:{
          AppRoutes.SplashScreen:(context)=>SplashScreen(),
          AppRoutes.OnboardingScreen:(context)=>OnboardingScreen(),

        }

    );
  }
}