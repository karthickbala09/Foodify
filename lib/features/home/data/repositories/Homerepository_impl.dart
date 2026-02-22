import 'package:vsflutter/features/home/data/datasources/home_remote_datasource.dart';
import 'package:vsflutter/features/home/data/models/FilterByCategory.dart' hide Meal;
import 'package:vsflutter/features/home/domain/repositories/Homerepository.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/releatedmeal.dart';


class HomerepositoryImpl implements HomeRepository{
 final HomeRemoteDataSource _homeRemoteDataSource;

  HomerepositoryImpl(this._homeRemoteDataSource);


  @override
  Future<List<Category>> getCategories() async {
    final categorymodel = await _homeRemoteDataSource.getCategories();
    return categorymodel.categories.map((model){
      return Category(
        id:model.idCategory,
        name:model.strCategory,
        image:model.strCategoryThumb,
        description:model.strCategoryDescription,
      );
    }).toList();
  }

  @override
  Future<List<Meal>> getMealsByCategory(String category) async {
     final  mealmodel  = await  _homeRemoteDataSource.getMealsByCategory(category);
     return mealmodel.meals.map((model){
      return Meal(
        id:model.idMeal,
        name:model.strMeal,
        image:model.strMealThumb,
      );
     }).toList();
  }

}


