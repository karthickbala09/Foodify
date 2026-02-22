import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:vsflutter/features/home/domain/entities/category.dart';
import 'package:vsflutter/features/home/domain/entities/releatedmeal.dart';
import 'package:vsflutter/features/home/domain/usecase/categoryUsecase.dart';
import 'package:vsflutter/features/home/domain/usecase/get_meal_Usecase.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCategories _getCategories;
  final GetmealByCategory _getmealByCategory;

  HomeBloc(this._getCategories, this._getmealByCategory) : super(HomeInitial()) {
    on<LoadHomeEvent>((event, emit)  async{
       emit(HomeLoading());
       try{
         final categories = await _getCategories();
         final defaultCategory = categories.first.name;
         final meals = await _getmealByCategory(defaultCategory);

         emit(HomeLoaded(categories: categories, meals: meals, selectedcategory: defaultCategory));
       }catch(e){
         emit(HomeError("Failed to Load Data"));
       }

    });

    // 🔹 When Category Selected
    on<CategorySelectedEvent>((event, emit) async {

      if (state is HomeLoaded) {

        final currentState = state as HomeLoaded;

        emit(HomeLoading());

        try {

          final meals =
          await _getmealByCategory(event.category);

          emit(HomeLoaded(
              categories: currentState.categories,
              meals: meals,
              selectedcategory: event.category));

        } catch (e) {
          emit(HomeError("Failed to load meals"));
        }
      }
    });








  }
}
