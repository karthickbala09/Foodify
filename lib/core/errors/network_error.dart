import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  Future<bool> _hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().secondarycolor,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Icon(
                Icons.signal_wifi_connected_no_internet_4,
                size: 200.sp,
                color: Colors.black,
              ),

              SizedBox(height: 20.h),

              Text(
                "No Internet Connection",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent,
                ),
              ),

              SizedBox(height: 10.h),

              Text(
                "Please turn on your internet connection.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 30.h),
              //
              // ElevatedButton(
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: AppColors().primarycolor,
              //   ),
              //   onPressed: () async {
              //     final hasInternet = await _hasInternet();
              //
              //     if (!hasInternet) {
              //       ScaffoldMessenger.of(context).showSnackBar(
              //         const SnackBar(
              //           backgroundColor: Colors.redAccent,
              //           content: Text("Still no internet connection"),
              //         ),
              //       );
              //     }
              //   },
              //   child: const Text(
              //     "Retry",
              //     style: TextStyle(color: Colors.white),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}