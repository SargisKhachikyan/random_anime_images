import 'package:api_image_project/presentation/models/image_data_model.dart';
import 'package:api_image_project/presentation/screens/main_screen/widgets/anime_image.dart';
import 'package:flutter/material.dart';

class ImageCard extends StatelessWidget {
  final ImageDataModel imageData;
  const ImageCard({super.key, required this.imageData});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
      //  color: Color(0xFF9C9C9C),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
         AnimeImage(imageUrl: imageData.imageUrl),
            const SizedBox(height: 8.0),
            Text(
              'Rating: ${imageData.rating}',
              style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              children: imageData.tags.map((tag) => Chip(label: Text(tag, style:  TextStyle(fontSize: 18.0, color: imageData.color)))).toList(),
            ),

         
          ],
        ),
      ),
    );
  }
}