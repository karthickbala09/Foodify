import 'package:vsflutter/features/home/domain/entities/releatedmeal.dart';
import 'package:vsflutter/features/home/domain/repositories/Homerepository.dart';

class GetmealByCategory{
  final HomeRepository _homeRepository;

  GetmealByCategory(this._homeRepository);
  Future<List<Meal>> call(String category) async{
     return await _homeRepository.getMealsByCategory(category);
  }

}