import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:home/Core/utils/app_assets.dart';
import 'package:home/Core/utils/app_colors.dart';

import '../../Core/widgets/custom_elevated_button.dart';
import '../../Core/widgets/custom_text_form.dart';

class ForgetPassword extends StatefulWidget{
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {



     @override
  Widget build(BuildContext context) {
    var width=  MediaQuery.of(context).size.width;
    var height= MediaQuery.of(context).size.height;
   return Scaffold(
     appBar: AppBar(
       backgroundColor:Theme.of(context).scaffoldBackgroundColor ,
       leading: IconButton(
           onPressed:() {
         Navigator.pop(context);
       }, icon: Icon(Icons.arrow_back,color: Theme.of(context).colorScheme.primary,)),
     ),
     backgroundColor: Theme.of(context).scaffoldBackgroundColor,
     body: SafeArea(
       child:  Padding(
         padding:  EdgeInsets.symmetric(
           vertical: height*0.04
         ),
         child: Column(
           children: [
             SizedBox(
               width: double.infinity,
               child: ColorFiltered(
                 // 1. ده الفلتر اللي هيوحد لون الصورة
                 colorFilter: ColorFilter.mode(
                   AppColors.primary, // استخدم لونك الأساسي بنسبة شفافية خفيفة
                   BlendMode.srcIn, // بيخلي الصورة تأخذ مسحة من لون التطبيق
                 ),
                 child: Image.asset(
                   AppAssets.forget_password,
                   fit: BoxFit.contain,
                 ),
               ),
             ),
             Gap(16),
             CustomElevatedButton(
               width: width*0.6,
               onPressed:() {

               },
               text: "Reset Password",
               textStyle: Theme.of(context).textTheme.labelLarge,),

           ],
         ),
       ),
     ),
   );
  }
}