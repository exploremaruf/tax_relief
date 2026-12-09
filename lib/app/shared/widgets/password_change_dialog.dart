import 'package:flutter/material.dart';
import 'package:tax_relief/app/core/constants/image_strings.dart';

class PasswordChangedDialog extends StatelessWidget {
  final VoidCallback onBackToLogin;

  const PasswordChangedDialog({super.key, required this.onBackToLogin});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success Icon
            Container(
              height: 132,
              width: 118,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Image.asset(
                AppImages.successIcon,
                height: 90,
                width: 90,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 14),

            const SizedBox(height: 5),

            // Title
            const Text(
              'Password Changed',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF252525),
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            const Text(
              'Your password has been updated. Log in\nwith your new password.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                height: 1.4,
                color: Color(0xFFAAAAAA),
              ),
            ),

            const SizedBox(height: 20),

            // Back to Login Button
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: onBackToLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF242528),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Back to Log In',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
