import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:home/Core/utils/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: AppColors.primary,
     appBar: AppBar(
       title: Text("data"),
     ),
   );
  }
}