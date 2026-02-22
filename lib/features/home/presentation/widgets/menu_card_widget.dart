import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vsflutter/features/Discription/data/repositories/repo_ipml.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../Discription/domain/usecase/usecase.dart';
import '../../../Discription/presentation/bloc/dicription_bloc.dart';
import '../../../Discription/presentation/screens/discription_screen.dart';

// 🔥 ADD THESE IMPORTS

class MenuCardWidget extends StatelessWidget {
  final String imageurl;
  final String name;
  final String mealId;

  const MenuCardWidget({
    super.key,
    required this.imageurl,
    required this.name,
    required this.mealId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {

        // 🔥 Create dependencies here (NO change to UI logic)
        final mealRepository = MealRepoImpl();
        final getMealDetail = GetMealDetail(mealRepository);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (_) => MealDetailBloc(getMealDetail),
              child: DiscriptionScreen(
                imgurl: imageurl,
                name: name,
                mealId: mealId,
              ),
            ),
          ),
        );
      },
      child: Container(
        height: 160.h,
        width: 140.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: AppColors().secondarycolor,
          border: Border.all(color: Colors.black),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(10.r),
              ),
              child: Image.network(
                imageurl,
                height: 120.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 6.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}