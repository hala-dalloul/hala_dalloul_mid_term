import 'package:mid_exam/models/meals.dart';
import 'package:mid_exam/view_models/api_services.dart';

class MealRepo {
  MealRepo(this._apiServices);
  final ApiServices _apiServices;

  Future<List<Meal>> getMeals(String id) {
    return _apiServices.fetchMeals(id);
  }
}