import 'package:flutter/material.dart';
import 'package:home/Core/utils/app_colors.dart';

typedef OnValidator = String? Function(String?)?;
class CustomTextFormField extends StatelessWidget {

  final String ?hintText;
  final String ?labelText;
  ///*
  //todo:  // لو عندك Widget من assets
  final Widget? prefixIcon;
  final Widget ?suffixIcon;


  ///** lw widget hyb2a sa3b awy control x en colors of icons hyb2a lazm  2 types assets => old,new.
  /// lw b2a iconData .. loooz♥♥♥ => keda control x colors of icons 3la 7sb theme  instead of a3ml kol icon lw7dy.
  ///*** => final iconColor = Theme.of(context).brightness == Brightness.light
  //     ? AppColors.redColor
  //     : AppColors.whiteColor;
  //
  // prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: iconColor) : null,
  //todo: كده أي TextFormField هيتغير لونه تلقائي لو غيرت الـ Theme.
  // lw min assets tmm sora bs color msh byt8ir ..
  //لازم تعدل الصورة
  // أو تستخدم ColorFiltered
  // أو SvgPicture
  // مع color:.
  //فلو هدفك تغيير اللون تلقائي حسب الـ theme → استخدم IconData.
  // لو هدفك تصميم أيقونة خاصة/logo/animated → استخدم Widget من assets.

//todo:  // لو عايز تستخدم IconData لتغيير اللون تلقائي
  final IconData? prefixIconData;
  final IconData ?suffixIconData;
  ///****

  final TextEditingController controller;
  final OnValidator ?validator;
  final TextInputType keyboardType;
  final int maxLines ;
  final bool obscureText ;
  final String obscuringCharacter ;



  CustomTextFormField({super.key,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    required this.controller,
    this.validator,
    this.keyboardType=TextInputType.text,
    this.maxLines=1,
    this.obscureText=false,
    this.obscuringCharacter="*",
    this.prefixIconData,
    this.suffixIconData
    //لو اتحط prefixIconData → نعمل Icon ونغير اللون حسب Theme
    // لو اتحط prefixIconWidget → نعرضه زي ما هو من الـ assets
  });

  @override
  Widget build(BuildContext context) {
    // نحدد لون الأيقونات حسب Theme
    final iconColor = Theme.of(context).brightness == Brightness.light
        ? AppColors.primary // لون Light
        : AppColors.primary; // لون Dark

    return TextFormField(
      controller:controller ,
      validator:validator ,
      keyboardType:keyboardType ,
      maxLines: maxLines,
      obscureText:obscureText ,
      obscuringCharacter:obscuringCharacter ,
      decoration: InputDecoration(
        hintText:hintText,
        labelText: labelText,


        prefixIcon: prefixIconData !=null ?
        Icon(prefixIconData,color: iconColor,):prefixIcon,



        suffixIcon: suffixIconData !=null?
        Icon(suffixIconData,color: iconColor,):
        suffixIcon,


      ),
    );
  }
}
//todo: ana 3mlt en ay custom_text_form_field=> yb2a all controls min hena tmm ☺☺
//todo : except -> eye toggle password typ leh ? 3ashan lazm a3ml convert from Stateless to Stateful . mawdo3 kbeeeer ☺
//todo:  suffixIcon: IconButton(onPressed: (){
//               setState(() {
//                 obscurePassword=!obscurePassword;
//               });
//             }, icon: Icon(obscurePassword?Icons.visibility_off:Icons.visibility,color:
//
//               Theme.of(context).brightness==Brightness.light?
//               AppColors.primaryLight:AppColors.whiteColor
//               ,),
//                 keda at7kmt bs x de enma ay haga tani heya defult ☺1☺☺♥♥