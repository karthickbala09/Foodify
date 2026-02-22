// presentation/bloc/meal_detail_event.dart

abstract class MealDetailEvent {}

class GetMealDetailEvent extends MealDetailEvent {
  final String mealId;

  GetMealDetailEvent(this.mealId);
}