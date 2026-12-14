import 'package:flutter/cupertino.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CachedImage extends StatelessWidget {
  const CachedImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      width: this.width,
      height: this.height,
      fit: this.fit,
      imageUrl: this.imageUrl ,
      errorWidget: (context, url, error) => Icon(Icons.error ,color: Colors.pink,),
    );
  }
}
