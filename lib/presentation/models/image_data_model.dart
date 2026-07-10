import 'dart:ui';

class ImageDataModel {
 final List<String> tags;
  final String rating;
  final String ratingNumber;
  final String imageUrl;
  final Color? color;

  ImageDataModel({
    required this.tags,
    required this.rating,
    required this.ratingNumber,
    required this.imageUrl,
    required this.color, 
  });

  factory ImageDataModel.fromApi(Map<String, dynamic> json) {
    return ImageDataModel(
      tags: List<String>.from(json['tags'] ?? []),
      rating: json['rating'] ?? '',
      ratingNumber: json['rating_number'] ?? '',
      imageUrl: json['url'] ?? '',
      color: json['color_dominant'] != null ? _colorFromJson(List<int>.from(json['color_dominant'])) : null,
    );
  }
}

Color _colorFromJson(List<int> colorList) {
  if (colorList.length != 3) {
    return Color.fromARGB(255, 0, 0, 0);
  }
  return Color.fromARGB(255, colorList[0], colorList[1], colorList[2]);
}
