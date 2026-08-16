import 'dart:async';

import 'package:flutter/material.dart';
import 'package:home/Core/utils/AppRoutes.dart';
import 'package:home/Core/utils/app_assets.dart';
import 'package:home/Core/utils/app_colors.dart';
import 'package:home/Core/utils/app_styles.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


@override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context,
          AppRoutes.OnboardingScreen);
    },
    );
  }

  @override
  Widget build(BuildContext context) {

    var width=  MediaQuery.of(context).size.width;
    var height= MediaQuery.of(context).size.height;


 return Scaffold(
   backgroundColor: AppColors.white,
body:
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Image.asset(AppAssets.onBoarding0),
    SizedBox(height: height*0.02,),
    Text("Food Couriers",style:
      AppStyles.title
      ),
  ],
),







 );
  }
}