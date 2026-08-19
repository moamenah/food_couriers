import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:home/Core/utils/AppRoutes.dart';
import 'package:home/Core/widgets/custom_elevated_button.dart';
import 'package:home/Core/widgets/custom_text_form.dart';

class LoginTab extends StatefulWidget{
  const LoginTab({super.key});

  @override
  State<LoginTab> createState() => _LoginTabState();
}

class _LoginTabState extends State<LoginTab> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    var width=  MediaQuery.of(context).size.width;
    var height= MediaQuery.of(context).size.height;
  return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    body: Form(
      key: formKey,
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child:  Column(
            children: [
              CustomTextFormField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }

                    return null;
                  },
                  keyboardType: TextInputType.text,
                  labelText:"Full name" ,
                  controller: emailController),
              Gap(20),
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
              Align(
                alignment: Alignment.bottomRight,
                child: TextButton(
                    onPressed: () {
Navigator.pushNamed(context, AppRoutes.ForgetPassword);

                } ,
                    child: Text("Forgot Password?",style: Theme.of(context).textTheme.displaySmall,)),
              ),
              CustomElevatedButton(
                width: width*0.6,
                onPressed:() {
                  if(formKey.currentState!.validate()){
                    //todo:
                  }
                },
                text: "Login",
                textStyle: Theme.of(context).textTheme.labelLarge,),

            ],
          ),
        ),
      ),
    ),
  );
  }
}