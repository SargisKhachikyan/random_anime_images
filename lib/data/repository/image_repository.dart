import 'package:api_image_project/data/services/image_api_service.dart/image_api_service.dart';
import 'package:api_image_project/presentation/models/image_data_model.dart';

class ImageRepository {
  final ImageApiService _apiService;

  ImageRepository(this._apiService);

  Future<ImageDataModel> getImage() async {
    final imageData = await _apiService.getImageData();
    return ImageDataModel.fromApi(imageData);
  }
}
