// presentation/bloc/meal_detail_state.dart
import 'package:vsflutter/features/Discription/domain/entities/discription_entity.dart';

abstract class MealDetailState {}

class MealDetailInitial extends MealDetailState {}

class MealDetailLoading extends MealDetailState {}

class MealDetailLoaded extends MealDetailState {
  final MealEntity meal;

  MealDetailLoaded(this.meal);
}

class MealDetailError extends MealDetailState {
  final String message;

  MealDetailError(this.message);
}