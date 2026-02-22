import 'package:vsflutter/features/Discription/domain/entities/discription_entity.dart';
import 'package:vsflutter/features/Discription/domain/repositories/discription_repo.dart';

class GetMealDetail{
  final MealRepository _mealRepository;

  GetMealDetail(this._mealRepository);
  Future<MealEntity> call(String mealId){
    return _mealRepository.getMealDetail(mealId);
  }

}