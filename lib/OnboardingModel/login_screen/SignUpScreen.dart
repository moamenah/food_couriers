import 'package:flutter/material.dart';
import 'package:home/Core/utils/app_assets.dart';
import 'package:home/Core/utils/app_colors.dart';
import 'package:home/Core/utils/app_styles.dart';
import 'package:home/Core/utils/app_theme.dart';
import 'package:home/OnboardingModel/login_screen/CreateAccountTab.dart';
import 'package:home/OnboardingModel/login_screen/LoginTab.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // لستة الأسماء فقط عشان لو حبينا نعدل أو نضيف اسم بعدين
  final List<String> tabsNames = ["Create Account", "Login"];
  //

  @override
  Widget build(BuildContext context) {

    var width=  MediaQuery.of(context).size.width;
    var height= MediaQuery.of(context).size.height;


   return DefaultTabController(
     length:tabsNames.length ,
     child: Scaffold(
       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
     body: SafeArea(
       child: Column(
         children: [
           SizedBox(
             height: height*0.4,
             child: Image.asset(AppAssets.onBoarding02,
               fit: BoxFit.contain,),
           ),
       
           //todo:
           TabBar(
               dividerColor: AppColors.transparent,
               labelStyle: AppStyles.tab1,
               unselectedLabelStyle: AppStyles.tab2,
               tabs:tabsNames.map((e) => Tab(text:e)).toList()
           ),
           Expanded(
             child: TabBarView(
               children: [
                 CreateAccountTab(),
                 LoginTab(),
               ],
             ),
           ),
       
           //todo:
       
         ],
       ),
     ),
   ),
   );
  }
}
//todo://
//
///
/// ليه بنستخدم map هنا؟ (وليه مش فور لوب عادية؟)
// التحويل (Mapping): دالة .map() دي بتاخد كل عنصر جوه اللستة (اللي هما "Create Account" و "Login") وتعدي عليه واحد واحد، وتقول له: "خد الكلمة دي وحطها جوه وجت اسمها Tab(text: name)".
//
// الـ toList() في الآخر ليه؟
// دالة .map() لوحدها في لغة Dart مش بترجع "لستة (List)" عادية، دي بترجّع حاجة اسمها Iterable (يعني مجموعة عناصر وراء بعضها). وبما إن الخاصية tabs: في الـ TabBar مش بتتقبل غير List من الـ Widgets، لازم في آخر السطر نكتب .toList() عشان نحول الـ Iterable ده لـ List يفهمها الفلاتر وتشتغل معاك صح.
/// //
/// /
/// /
///