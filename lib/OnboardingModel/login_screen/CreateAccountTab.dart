import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:home/Core/utils/app_assets.dart';
import 'package:home/Core/utils/app_colors.dart';
import 'package:home/Core/widgets/custom_elevated_button.dart';
import 'package:home/Core/widgets/custom_text_form.dart';


class CreateAccountTab extends StatefulWidget{
  const CreateAccountTab({super.key});

  @override
  State<CreateAccountTab> createState() => _CreateAccountTabState();
}

class _CreateAccountTabState extends State<CreateAccountTab> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = true;
  final formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    var width=  MediaQuery.of(context).size.width;
    var height= MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Padding(
        padding:  EdgeInsets.symmetric(vertical:height*0.02 ),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  CustomTextFormField(
                  validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name';
                      }

                      return null;
                      },
                    keyboardType: TextInputType.text,
              labelText:"Full name" ,
                      controller: nameController),
                  Gap(15),
                  CustomTextFormField(
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email';
                        }

                        return null;
                      },
                      keyboardType: TextInputType.text,
                      labelText:"Email address" ,
                      controller: emailController),
                  Gap(15),
                  CustomTextFormField(
                    obscureText: obscurePassword,
                      suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscurePassword=!obscurePassword;
                            });
                          },
                          icon: Icon(obscurePassword?
                          Icons.visibility_off:
                          Icons.visibility)),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your Password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }

                        return null;

                      },

                      keyboardType: TextInputType.text,
                      labelText:"Password" ,
                      controller: passwordController),
                  Gap(15),
              CustomElevatedButton(
                width: width*0.6,
                  onPressed:() {
              if(formKey.currentState!.validate()){
                //todo:
              }
                  },
                  text: "Sign Up",
                textStyle: Theme.of(context).textTheme.labelLarge,),
                  Gap(15),
                  CustomElevatedButton(
                    iconWidget:Image.asset(AppAssets.google),
                    backgroundColor: AppColors.white,
                    width: width*0.6,
                    onPressed:() {

                    },
                    text: "Sign up with Google",
                    textStyle: Theme.of(context).textTheme.bodyMedium,),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}