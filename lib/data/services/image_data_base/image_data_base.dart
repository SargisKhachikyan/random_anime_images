import 'dart:convert';

import 'package:api_image_project/presentation/models/image_data_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

class ImageDataBase {
  static Database? _db;
  
  static Future<void> initDb() async {
    String databasesPath = await getDatabasesPath();
    String path = '$databasesPath/image_database.db';
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE images (
            id INTEGER PRIMARY KEY ,
            url TEXT NOT NULL,
            rating TEXT,
            rating_number TEXT,
            tags TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertImageData(ImageDataModel imageData) async {
    await _db!.insert(
      'images',
      {
        'url': imageData.imageUrl,
        'rating': imageData.rating,
        'rating_number': imageData.ratingNumber,
        'tags': jsonEncode(imageData.tags),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    final data = await _db!.query('images');
  }
}
