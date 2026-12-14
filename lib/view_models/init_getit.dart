import 'package:get_it/get_it.dart';
import 'package:mid_exam/repositories/category_repo.dart';
import 'package:mid_exam/repositories/meal_repo.dart';
import 'package:mid_exam/view_models/api_services.dart';
import 'package:mid_exam/view_models/category_service.dart';


GetIt getIt = GetIt.instance;

void setUpGetIt(){
  getIt.registerLazySingleton<NavigationService>(() =>NavigationService());
  getIt.registerLazySingleton<ApiServices>(() => ApiServices());

  getIt.registerSingleton<CategoryRepo>(CategoryRepo(getIt<ApiServices>()));
  getIt.registerLazySingleton<MealRepo>(() => MealRepo(getIt<ApiServices>()));

}