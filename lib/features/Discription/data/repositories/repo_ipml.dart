import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:vsflutter/core/network/Apiconstant.dart';
import 'package:vsflutter/features/Discription/domain/entities/discription_entity.dart';
import 'package:vsflutter/features/Discription/domain/repositories/discription_repo.dart';

import '../model/discription_model.dart';

class MealRepoImpl extends MealRepository {
  @override
  Future<MealEntity> getMealDetail(String mealId) async {
    final response = await http.get(
        Uri.parse(ApiConstants.mealDetails(mealId)));
    if (response.statusCode == 200) {
      final jsondata = json.decode(response.body);
      return MealDetailModel.fromJson(jsondata);
    } else {
      throw Exception("Failed to load meal details");
    }
  }
}