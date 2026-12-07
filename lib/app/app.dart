import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tax_relief/app/features/onboarding/views/onboarding_splash_view.dart';
import 'package:tax_relief/app/features/onboarding/views/splash_view.dart';

class TaxRelief extends StatelessWidget {
  const TaxRelief({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: SplashView(),
      theme: ThemeData(fontFamily: GoogleFonts.manrope().fontFamily),
    );
  }
}
