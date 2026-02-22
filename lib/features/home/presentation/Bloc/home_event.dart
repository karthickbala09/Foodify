part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}
class LoadHomeEvent extends HomeEvent{}
 class CategorySelectedEvent extends HomeEvent{
  final String category;

  CategorySelectedEvent(this.category);

 }
