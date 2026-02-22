import 'package:vsflutter/features/home/domain/entities/category.dart';
import 'package:vsflutter/features/home/domain/repositories/Homerepository.dart';
class GetCategories{
  final HomeRepository _homeRepository;

  GetCategories(this._homeRepository);
  Future<List<Category>> call() async{
    return await _homeRepository.getCategories();
  }

}