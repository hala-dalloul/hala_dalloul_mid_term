import 'package:flutter/material.dart';
import 'package:mid_exam/models/category.dart';
import 'package:mid_exam/repositories/category_repo.dart';
import 'package:mid_exam/screens/category_meals.dart';
import 'package:mid_exam/view_models/init_getit.dart';
import 'package:mid_exam/widget/category_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Category>> _categoriesFuture;

  @override
  void initState() {
    super.initState();
    _categoriesFuture = getIt<CategoryRepo>().getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: FutureBuilder<List<Category>>(
        future: _categoriesFuture,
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

          return GridView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final item = categories[index];
              return InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => CategoryMeals(categoryName: item.strCategory)));
                },
                child: CategoryCard(
                  imageUrl: item.strCategoryThumb,
                  name: item.strCategory,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
