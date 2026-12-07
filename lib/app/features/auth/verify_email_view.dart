import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/core/constants/image_strings.dart';
import 'package:tax_relief/app/features/auth/signup_view.dart';
import 'package:tax_relief/app/shared/widgets/custom_text_field.dart';

class VerifyEmailView extends StatefulWidget {
  const VerifyEmailView({super.key});

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.onboadringBg),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.white.withOpacity(0.4),
            BlendMode.lighten,
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leadingWidth: 80,
          leading: Padding(
            padding: const EdgeInsets.only(
              left: 30,
              top: 8,
              right: 8,
              bottom: 8,
            ),
            child: InkWell(
              onTap: () {
                Get.back();
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(Icons.arrow_back),
                ),
              ),
            ),
          ),
          title: Text(
            'Verify your email',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 56),
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainerBg,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.mail_outline,
                            size: 40,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Check your inbox',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'We sent a 6-digit code to keira@example.com. Enter it below to activate your account.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 18),
                      MaterialPinField(
                        length: 6,
                        onCompleted: (pin) => print('PIN: $pin'),
                        onChanged: (value) => print('Changed: $value'),
                        theme: MaterialPinTheme(
                          shape: MaterialPinShape.outlined,
                          cellSize: Size(48, 52),
                          borderRadius: BorderRadius.circular(16),
                          fillColor: AppColors.surface,
                          borderColor: AppColors.border,
                        ),
                      ),
                      SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Didn’t get it? '),
                          InkWell(
                            onTap: () {},
                            child: Text(
                              'Resend in 00:34',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 44),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          fixedSize: const Size(380, 56),
                          backgroundColor: AppColors.buttonPrimary,
                          foregroundColor: AppColors.buttonText,
                        ),
                        onPressed: () {
                          Get.to(VerifyEmailView());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Verify Email',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 16),
                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                      SizedBox(height: 18),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Wrong email? Change it',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
