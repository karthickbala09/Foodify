part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class HomeLoading extends HomeState{}

class HomeLoaded extends HomeState{
  final List<Category> categories;
  final List<Meal> meals;
  final String selectedcategory;

  HomeLoaded({required this.categories, required this.meals, required this.selectedcategory});

}
class HomeError extends HomeState{
  final String errormsg;

  HomeError(this.errormsg);

}
