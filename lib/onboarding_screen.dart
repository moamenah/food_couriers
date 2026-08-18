import 'package:flutter/material.dart';
import 'package:home/Core/utils/AppRoutes.dart';
import 'package:home/Core/utils/app_assets.dart';
import 'package:home/Core/utils/app_colors.dart';
import 'package:home/Core/utils/app_styles.dart';
import 'package:home/OnboardingModel/OnboardingModel.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget{
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

void nextPage(){
  if(currentPage<pages.length-1){
    pageController.nextPage(
        duration: Duration(milliseconds: 400),
        curve:Curves.easeInOut);
  }
 else{
   Navigator.pushNamed(context, AppRoutes.SignUpScreen);
  }
}
void skipOnboarding(){
  Navigator.pushNamed(context, AppRoutes.SignUpScreen);
}
  final PageController pageController= PageController();
int currentPage = 0;

@override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }


  final List<OnboardingModel>pages=[
    OnboardingModel(
        image: AppAssets.onBoarding01,
        title: "Select the \nFavorites Menu",
        description: "Now eat well, don't leave the house,You can \n choose your favorite food only with \n one click"),
    //*
    OnboardingModel(
        image: AppAssets.onBoarding02,
        title: "Good food at \n a cheap price",
        description:"You can eat at expensive \n restaurants with \n affordable price"),
  ];

  @override
  Widget build(BuildContext context) {
    var width=  MediaQuery.of(context).size.width;
    var height= MediaQuery.of(context).size.height;
    return Scaffold(
backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                itemCount: pages.length,
                controller: pageController,
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                itemBuilder: (context, index) {
                  final page = pages[index];

                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.asset(page.image),
                        ),

                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: AppStyles.title1,
                        ),

                        SizedBox(
                          height: height * 0.02,
                        ),

                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: AppStyles.subtitle,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),

            SizedBox(
              width: width*0.6,
              child: ElevatedButton(
                  onPressed: () {
                    nextPage();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary, // أضفنا اللون هنا عشان يظهر صح
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:Text("Next",
                    style: AppStyles.button1,)
              ),
            ),

           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
                TextButton(
                  onPressed: () {
                    skipOnboarding();
                 },
                  child: Text(
                   "Skip",
                   style: AppStyles.button,
                                     ),
                ),
               AnimatedSmoothIndicator(
                 effect:ExpandingDotsEffect(
                     activeDotColor: AppColors.primary,
                     dotColor: AppColors.darkGray,
                     dotWidth: 11,
                     dotHeight: 11,
                     expansionFactor: 3,
                     spacing: 6
                 ),
                 activeIndex: currentPage,
                 count: pages.length,
                 onDotClicked: (index) {
                   pageController.animateToPage(
                       index,
                       duration: Duration(milliseconds: 400),
                       curve: Curves.easeInOut);
                 },
               ),
               IconButton(onPressed: () {
nextPage();

               }, icon:Icon(Icons.arrow_forward,

                 color: AppColors.primary,)),
             ],
           ),
          ],
        ),
      ),
    );
  }
}