import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:vsflutter/features/home/data/datasources/home_remote_datasource.dart';
import 'package:vsflutter/features/home/data/models/FilterByCategory.dart';

import '../../../../core/network/Apiconstant.dart';
import '../models/categorymodel.dart';



class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final http.Client client;
  HomeRemoteDataSourceImpl(this.client);

  @override
  Future<Category> getCategories() async {

    final response =  await client.get(Uri.parse(ApiConstants.categories));

    if (response.statusCode == 200) {

      final jsonData = json.decode(response.body);

      return Category.fromJson(jsonData);
    } else {
      throw Exception("Failed to load categories");
    }

  }

  @override
  Future<FilterCategory> getMealsByCategory(String category) async {
   final response = await client.get(Uri.parse(ApiConstants.filterByCategory(category)));
   if(response.statusCode == 200){
     final jsonData = json.decode(response.body);
     return FilterCategory.fromJson(jsonData);
   }
   else{
     throw Exception('Failed to load meals');
   }
  }

}
