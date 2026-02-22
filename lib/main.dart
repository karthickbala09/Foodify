import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/errors/network_listner.dart';
import 'core/network/gemini_service.dart';

import 'features/chatbot/presentation/screens/chat_bloc.dart';
import 'features/chatbot/data/repo_impl/Chat_repoImpl.dart';
import 'features/chatbot/domain/usecse/chat_usecase.dart';

import 'features/home/data/datasources/HomeremoteDataSource_Imp.dart';
import 'features/home/data/repositories/Homerepository_impl.dart';
import 'features/home/domain/usecase/categoryUsecase.dart';
import 'features/home/domain/usecase/get_meal_Usecase.dart';
import 'features/home/presentation/Bloc/home_bloc.dart';
import 'features/home/presentation/pages/home_page.dart';

import 'features/Discription/data/repositories/repo_ipml.dart';
import 'features/Discription/domain/usecase/usecase.dart';
import 'features/Discription/presentation/bloc/dicription_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔐 Load .env before app starts
  await dotenv.load(fileName: ".env");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final client = http.Client();

    /// 🔥 HOME FEATURE DEPENDENCIES
    final remoteDataSource = HomeRemoteDataSourceImpl(client);
    final homeRepository = HomerepositoryImpl(remoteDataSource);
    final getCategories = GetCategories(homeRepository);
    final getMealsByCategory = GetmealByCategory(homeRepository);

    /// 🔥 MEAL DETAIL DEPENDENCIES
    final mealRepository = MealRepoImpl();
    final getMealDetail = GetMealDetail(mealRepository);

    /// 🔥 CHAT FEATURE DEPENDENCIES
    final geminiService = GeminiService();
    final chatRepository = ChatRepositoryImpl(geminiService);
    final sendMessageUseCase = SendMessageUseCase(chatRepository);

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            textTheme: GoogleFonts.poppinsTextTheme(),
          ),

          /// 🌐 Global Internet Listener
          builder: (context, child) {
            return NetworkListener(
              child: child!,
            );
          },

          home: MultiBlocProvider(
            providers: [

              /// 🔥 Home Bloc
              BlocProvider(
                create: (context) =>
                HomeBloc(getCategories, getMealsByCategory)
                  ..add(LoadHomeEvent()),
              ),

              /// 🔥 Meal Detail Bloc
              BlocProvider(
                create: (context) =>
                    MealDetailBloc(getMealDetail),
              ),

              /// 🔥 Chat Bloc
              BlocProvider(
                create: (context) =>
                    ChatBloc(sendMessageUseCase),
              ),

            ],
            child: const Homepage(),
          ),
        );
      },
    );
  }
}