
import 'package:vsflutter/features/home/data/models/FilterByCategory.dart';

import '../models/categorymodel.dart';

abstract class  HomeRemoteDataSource{
  Future<Category> getCategories();
  Future<FilterCategory> getMealsByCategory(String category);
}