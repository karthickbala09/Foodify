import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:vsflutter/core/constants/app_colors.dart';
import 'package:vsflutter/core/constants/app_text.dart';
import 'package:vsflutter/features/Discription/presentation/widgets/conatiner.dart';
import '../../../../core/network/gemini_service.dart';
import '../../../chatbot/data/repo_impl/Chat_repoImpl.dart';
import '../../../chatbot/domain/usecse/chat_usecase.dart';
import '../../../chatbot/presentation/screens/chat_bloc.dart';
import '../../../chatbot/presentation/screens/chat_screen.dart';
import '../bloc/dicription_bloc.dart';
import '../bloc/dicription_event.dart';
import '../bloc/dicription_state.dart';

class DiscriptionScreen extends StatefulWidget {
  final String mealId;
  final String imgurl;
  final String name;

  const DiscriptionScreen({
    super.key,
    required this.mealId,
    required this.imgurl,
    required this.name,
  });

  @override
  State<DiscriptionScreen> createState() => _DiscriptionScreenState();
}

class _DiscriptionScreenState extends State<DiscriptionScreen> {

  @override
  void initState() {
    super.initState();

    /// 🔥 Trigger API Call
    context
        .read<MealDetailBloc>()
        .add(GetMealDetailEvent(widget.mealId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().secondarycolor,
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white, // 🔥 makes back arrow white
        ),
        backgroundColor: AppColors().primarycolor,
        automaticallyImplyLeading: true,
        title: AppText.details,
        centerTitle: true,
      ),
      body: BlocBuilder<MealDetailBloc, MealDetailState>(
        builder: (context, state) {

          /// 🔄 Loading State
          if (state is MealDetailLoading) {
            return  Center(
              child:   Lottie.asset(
                'assets/loader.json',
                height: 300.h,
                width: 300.w,

              )
            );
          }

          /// ❌ Error State
          if (state is MealDetailError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          /// ✅ Loaded State
          if (state is MealDetailLoaded) {

            final meal = state.meal;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Image
                  SizedBox(
                    height: 350.h,
                    width: double.infinity,
                    child: Image.network(
                      meal.image,
                      fit: BoxFit.cover,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  /// Title
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      meal.name,
                      style: AppText.styless3,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// Ingredients Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: InfoSectionWidget(
                      title: "Ingredients",
                      items: meal.ingredients,
                    ),
                  ),

                  /// Instructions Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: InfoSectionWidget(
                      title: "Instructions",
                      items: meal.steps,
                    ),
                  ),

                  SizedBox(height: 30.h),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
       floatingActionButton: Container(
    decoration: BoxDecoration(
    shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [Color(0xFFFF6F00), Color(0xFFFF3D00)],
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.purple.withOpacity(0.5),
          blurRadius: 15,
        ),
      ],
    ),
    child: FloatingActionButton(
    backgroundColor: Colors.transparent,
    elevation: 0,
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (_) {
                final geminiService = GeminiService();
                final repository = ChatRepositoryImpl(geminiService);
                final useCase = SendMessageUseCase(repository);
                return ChatBloc(useCase);
              },
              child: const ChatScreen(),
            ),
          ),
        );
      },
    child: Icon(
    Icons.auto_awesome,
    size: 26.sp,
    color: Colors.white,
    ),
    ),
    ),
    );
  }
}