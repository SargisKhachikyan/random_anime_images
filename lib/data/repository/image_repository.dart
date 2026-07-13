import 'dart:io';
import 'package:api_image_project/data/services/image_api_service.dart/image_api_service.dart';
import 'package:api_image_project/data/services/image_data_base/image_data_base.dart';
import 'package:api_image_project/presentation/models/image_data_model.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class ImageRepository {
  int counter = 0;
  final ImageApiService _apiService;
  final ImageDataBase _dataBaseService = ImageDataBase();

  ImageRepository(this._apiService);

  Future<ImageDataModel> getImage() async {
    final imageData = await _apiService.getImageData();

    final imageDataModel =  ImageDataModel.fromApi(imageData);
    final localPath = await _makeImageLocal(imageDataModel.imageUrl);

    final updatedImageModel = imageDataModel.copyWith(imageUrl: localPath);
    
    await _dataBaseService.insertImageData(updatedImageModel);
    
    return updatedImageModel;
  } 

  Future<String> _makeImageLocal(String url) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/image${++counter}.jpg');
    final http.Response responseData = await http.get(Uri.parse(url));
    await file.writeAsBytes(responseData.bodyBytes.buffer.asUint8List(responseData.bodyBytes.offsetInBytes, responseData.bodyBytes.lengthInBytes));

    return file.path;
  }
}
