import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vsflutter/core/constants/app_colors.dart';

class AppText{

  static Widget title  =  Text("Foodify",
    style: GoogleFonts.poppins(fontWeight: FontWeight.w700,
      color: Colors.white,
      letterSpacing: 1.w,
      fontSize: 28.sp,

    ),);
 static Widget subtitle  =
 Text("Your smart cooking companion",
   style: GoogleFonts.poppins(fontWeight: FontWeight.w500,
     color: Colors.white,

     fontSize: 14.sp,

   ),);
 static Widget dishes =
 Text(
   "Dishes",
   style: GoogleFonts.poppins(
     fontSize: 16.sp,
     fontWeight: FontWeight.w500,
   ),
 );
  static Widget details  =  Text("Details",
    style: GoogleFonts.poppins(fontWeight: FontWeight.w700,
      color: Colors.white,
      letterSpacing: 1.w,
      fontSize: 28.sp,

    ),);
  static Widget assistant =  Text("Assistant",
    style: GoogleFonts.poppins(fontWeight: FontWeight.w700,
      color: Colors.white,
      letterSpacing: 1.w,
      fontSize: 28.sp,

    ),);
 static TextStyle styless =  GoogleFonts.poppins(fontWeight: FontWeight.w400,fontSize: 12.sp) ;
  static TextStyle styless2 =  GoogleFonts.poppins(fontWeight: FontWeight.w400,color: AppColors().primarycolor,fontSize: 12.sp) ;
  static TextStyle styless3 =  GoogleFonts.poppins(fontWeight: FontWeight.bold,color: AppColors().blacktext,fontSize: 22.sp,) ;
}