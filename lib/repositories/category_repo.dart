import 'package:mid_exam/models/category.dart';
import 'package:mid_exam/view_models/api_services.dart';

class CategoryRepo {
  CategoryRepo(this._apiServices);
  final ApiServices _apiServices;

  Future<List<Category>> getCategories() {
    return _apiServices.fetchCategory();
  }
}