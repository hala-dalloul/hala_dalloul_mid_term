import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mid_exam/widget/cached_image.dart';

class MealCard extends StatelessWidget {
  final String? imageUrl;

  final String? name;
  final double? width;
  final double? height;
  final BoxFit? fit;

  const MealCard({
    super.key,
    required this.imageUrl,
    required this.name,
    this.width,
    this.height,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Row(
        children: [
          CachedImage(
            imageUrl: this.imageUrl!!,
            width: this.width,
            height: this.height,
            fit: this.fit,
          ),
          SizedBox(width: 10,),
          Expanded(
            child: Text(
              this.name!!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
