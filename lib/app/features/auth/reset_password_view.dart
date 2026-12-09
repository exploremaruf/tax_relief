import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_resend_timer/otp_resend_timer.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/core/constants/image_strings.dart';
import 'package:tax_relief/app/features/auth/login_view.dart';
import 'package:tax_relief/app/features/auth/widgets/custom_otp_fields_widget.dart';
import 'package:tax_relief/app/shared/widgets/custom_header.dart';
import 'package:tax_relief/app/shared/widgets/custom_text_field.dart';
import 'package:tax_relief/app/shared/widgets/password_change_dialog.dart';

class ResetPasswordView extends StatefulWidget {
  const new({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final TextEditingController controller = TextEditingController();
  final otpcontroller = OtpResendTimerController(initialTime: 30);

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
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 34),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24),
              Text(
                'Account recovery',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 4),
              CustomHeader(title: 'Reset Password', size: 30),
              SizedBox(height: 4),
              Text(
                'Choose a new password you will remember.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 38),
              CustomInputFields(
                label: 'New Password', hinttext: 'Enter New Password',),
              SizedBox(height: 24,),
              CustomInputFields(label: 'Confirm Password',
                  hinttext: 'Confirm you new password'),

              SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(380, 56),
                  backgroundColor: AppColors.buttonPrimary,
                  foregroundColor: AppColors.buttonText,
                ),
                onPressed: () async {
                  Get.dialog(
                    PasswordChangedDialog(
                      onBackToLogin: () {
                        Get.offAll(() => LoginView());
                      },
                    ),
                  );
                },

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Save Changes',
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
            ],
          ),
        ),
      ),
    );
  }
}
