import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_project/View/widgets/custom_textfield.dart';
import 'package:flutter_project/utils/app_textstyles.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          //Back Button
          children: [
            IconButton(
              onPressed: () => Get.back(),
              icon: Icon(
                Icons.arrow_back_ios,
                color: isDark? Colors.white : Colors.black,
              ),
            ),

            const SizedBox(height: 20,),

            //Reset password text
            Text(
              'Reset Password',
              style: AppTextStyle.withColor(
                  AppTextStyle.h1,
                  Theme.of(context).textTheme.bodyLarge!.color!,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'Enter your email to Reset your Password',
              style: AppTextStyle.withColor(
                AppTextStyle.bodyLarge,
                isDark? Colors.grey[400]! : Colors.grey[600]!,

              ),
            ),
            const SizedBox(height: 40,),

            //email textfield
            CustomTextfield(label: 'Email',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              controller: _emailController,
              validator: (value){
                if(value == null || value.isEmpty){
                  return 'Please enter your email';
                }
                if(!GetUtils.isEmail(value)){
                  return 'Please enter a valid Email';
                }
                return null;
              },
            ),

            const SizedBox(height: 24),
            //send reset link button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){
                showSuccessDialog(context);
              } ,
                  child: Text(
                    'Send reset link',
                    style: AppTextStyle.withColor(
                    AppTextStyle.buttonMedium,
                    Colors.white,
                  ),
              ),
            ),
            )
          ],
        ),
      )),
    );
  }
  //Show success dialog
void showSuccessDialog(BuildContext context){
    Get.dialog(
      AlertDialog(
        title: Text(
          'Chek your Email',
          style: AppTextStyle.h3,
        ),
        content: Text(
          'We have sent password recovery instructions to your email.',
          style: AppTextStyle.bodyMedium,
        ),
        actions: [
          TextButton(onPressed: () => Get.back(),
              child: Text('OK',
                style: AppTextStyle.withColor(
                  AppTextStyle.buttonMedium,
                  Theme.of(context).primaryColor,
                ),
                ),
          )
        ],
      )
    );
  }
}
