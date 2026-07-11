import 'dart:io';

import 'package:flutter/widgets.dart';

class AnimeImage extends StatelessWidget {
  final String imageUrl;
  const AnimeImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Image.file(
      File(imageUrl),
      width: 300,
      height: 300,
      fit: BoxFit.cover,
    );
  }
}
