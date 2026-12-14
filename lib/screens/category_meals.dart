import 'package:flutter/material.dart';
import 'package:mid_exam/models/meals.dart';
import 'package:mid_exam/repositories/meal_repo.dart';
import 'package:mid_exam/view_models/init_getit.dart';
import 'package:mid_exam/widget/meal_card.dart';

String xx ="";
class CategoryMeals extends StatefulWidget {
  final dynamic categoryName;

  const CategoryMeals({super.key, required this.categoryName});

  @override
  State<CategoryMeals> createState() => _CategoryMeals();

}

class _CategoryMeals extends State<CategoryMeals> {
  late Future<List<Meal>> _mealsList;

  @override
  void initState() {
    super.initState();
    _mealsList = getIt<MealRepo>().getMeals(widget.categoryName);
    // mealsFuture = fetchMeals();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: FutureBuilder<List<Meal>>(
        future: _mealsList,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Fail"));
          }

          final categories = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final item = categories[index];
              return InkWell(
                onTap: (){

                },
                child: MealCard(
                  imageUrl: item.strMealThumb,
                  name: item.strMeal,
                  width: 100,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
