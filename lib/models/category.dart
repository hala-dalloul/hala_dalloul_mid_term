import 'dart:convert';

class Category {
  Category({
    required this.idCategory,
    required this.strCategory,
    required this.strCategoryThumb,
    required this.strCategoryDescription,
  });

  final int idCategory;
  final String strCategory;
  final String strCategoryThumb;
  final String strCategoryDescription;


  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      idCategory: int.tryParse(json['idCategory'].toString()) ?? 0,
      strCategory: json['strCategory'] ?? '',
      strCategoryThumb: json['strCategoryThumb'] ?? '',
      strCategoryDescription: json['strCategoryDescription'] ?? '',
    );
  }


  Map<String, dynamic> toJson() =>{
    'idCategory': idCategory,
    'strCategory': strCategory,
    'strCategoryThumb': strCategoryThumb,
    'strCategoryDescription': strCategoryDescription,
  };

  @override
  String toString() => 'Category(${jsonEncode(toJson())})';
}