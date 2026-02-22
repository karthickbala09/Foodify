// presentation/bloc/meal_detail_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/usecase.dart';
import 'dicription_event.dart';
import 'dicription_state.dart';


class MealDetailBloc extends Bloc<MealDetailEvent, MealDetailState> {

  final GetMealDetail getMealDetail;

  MealDetailBloc(this.getMealDetail)
      : super(MealDetailInitial()) {

    on<GetMealDetailEvent>((event, emit) async {

      emit(MealDetailLoading());

      try {
        final meal = await getMealDetail(event.mealId);

        emit(MealDetailLoaded(meal));

      } catch (e) {
        emit(MealDetailError(e.toString()));
      }
    });
  }
}