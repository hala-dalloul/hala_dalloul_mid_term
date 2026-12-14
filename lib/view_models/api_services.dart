import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:mid_exam/constants/app_api.dart';
import 'package:http/http.dart' as http;
import 'package:mid_exam/models/category.dart';
import 'package:mid_exam/models/meals.dart';

class ApiServices {

  Future<List<Category>> fetchCategory() async {
    final url = Uri.parse("${AppApi.api_url}categories.php");

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decodedData = jsonDecode(response.body);

        final List<dynamic> categoriesList = decodedData['categories'] ?? [];

        return categoriesList
            .map<Category>((element) => Category.fromJson(element))
            .toList();
      } else {
        throw Exception("Failed to load category: ${response.statusCode}");
      }
    } catch (e) {
      log("Error fetching categories: $e");
      rethrow;
    }
  }


  Future<List<Meal>> fetchMeals(String id) async {
    final url = Uri.parse('${AppApi.api_url}filter.php?c=$id');

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decodedData = jsonDecode(response.body);
        final List<dynamic> mealsList = decodedData['meals'] ?? [];

        if (mealsList.isNotEmpty) {
          log(mealsList[0].toString());
        } else {
          log('No meals found for category: $id');
        }

        return mealsList
            .map<Meal>((element) => Meal.fromJson(element))
            .toList();
      } else {
        throw Exception('Failed to load meals: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching meals: $e');
    }
  }


}