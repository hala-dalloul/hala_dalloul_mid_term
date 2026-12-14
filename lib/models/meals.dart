class Meal {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;
  final String? strArea;
  final String? strCountry;

  Meal({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
    this.strArea,
    this.strCountry,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? 'niii',
      strMealThumb: json['strMealThumb'] ?? '',
      strArea: json['strArea'],
      strCountry: json['strCountry'],
    );
  }
}
