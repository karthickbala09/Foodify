import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:vsflutter/core/constants/app_colors.dart';
import 'package:vsflutter/core/constants/app_text.dart';
import 'package:vsflutter/features/home/presentation/Bloc/home_bloc.dart';
import 'package:vsflutter/features/home/presentation/widgets/category_card.dart';
import 'package:vsflutter/features/home/presentation/widgets/menu_card_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.title,
              SizedBox(height: 5.h),
              AppText.subtitle,
              SizedBox(height: 5.h),
              // Container(
              //   height: 50.h,
              //   width: 300.w,
              //   decoration: BoxDecoration(
              //     color: Colors.white,
              //     borderRadius: BorderRadius.circular(10.r),
              //   ),
              // ),
              BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {

                  String selectedCategory = "";

                  if (state is HomeLoaded) {
                    selectedCategory = state.selectedcategory;
                  }

                  return Container(
                    height: 50.h,
                    width: 300.w,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text("Category: ${ selectedCategory.isEmpty
                        ? "Select Category"
                        : selectedCategory}",

                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors().blacktext,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        toolbarHeight: 140.h,
        backgroundColor: AppColors().primarycolor,
      ),

      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {

          if (state is HomeLoading) {
            return Center(child: Lottie.asset(
              'assets/loader.json',
              height: 300.h,
              width: 300.w,

            ));
          }

          if (state is HomeError) {
            return Center(child: Text(state.errormsg));
          }

          if (state is HomeLoaded) {

            final categories = state.categories;
            final meals = state.meals;
            final selectedCategory = state.selectedcategory;


            return Column(
              children: [
                Expanded(
                  child: Row(
                    children: [

                      // LEFT SIDE
                      Material(
                        elevation: 4,
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(20.r)),
                        child: Container(
                          width: 75.w,
                          decoration: BoxDecoration(
                            color: AppColors().secondarycolor,
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(20.r)),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(8.w),
                            child: ListView.builder(
                              itemCount: categories.length,
                              itemBuilder: (context, index) {

                                final category = categories[index];
                                final isselected = category.name ==selectedCategory;
                                return GestureDetector(
                                  onTap: () {
                                    context.read<HomeBloc>().add(
                                      CategorySelectedEvent(category.name),
                                    );
                                  },
                                  child: Column(
                                    children: [
                                      // Text("Dishes",style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.w700),),
                                      // SizedBox(height:5.h,),
                                      CategoryCard(
                                        imageUrl: category.image, color: isselected? AppColors().primarycolor:AppColors().blacktext,
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        category.name,
                                        style: isselected?AppText.styless2:AppText.styless,

                                      ),
                                      SizedBox(height: 10.h),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),

                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F7F7),
                          ),

                          child: GridView.builder(
                            padding: EdgeInsets.all(8.w),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, // 🔥 2 column layout
                              crossAxisSpacing: 10.w,
                              mainAxisSpacing: 10.h,
                              childAspectRatio: 0.75, // adjust if needed
                            ),
                            itemCount: meals.length,
                            itemBuilder: (context, index) {

                              final meal = meals[index];

                              return MenuCardWidget(
                                imageurl: meal.image,
                                name: meal.name, mealId:meal.id,
                              );
                            },
                          ),
                        ),
                      ),


                    ],
                  ),
                ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
