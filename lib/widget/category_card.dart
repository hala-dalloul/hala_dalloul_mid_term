import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mid_exam/widget/cached_image.dart';

class CategoryCard extends StatelessWidget {
  final String? imageUrl;

  final String? name;
  final double? width;
  final double? height;
  final BoxFit? fit;

  const CategoryCard({
    super.key,
    required this.imageUrl,
    required this.name,
    this.width,
    this.height,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          CachedImage(
            imageUrl: this.imageUrl!!,
            width: this.width,
            height: this.height,
            fit: this.fit,
          ),
          Text(this.name!)
        ],
      ),
    );
  }
}
