import 'package:api_image_project/presentation/models/image_data_model.dart';

class ImageState {
  final ImageDataModel? imageData;
  final bool isLoading;

  ImageState({this.imageData,  this.isLoading = true});

  ImageState copyWith({ImageDataModel? imageData , bool? isLoading}) {
    return ImageState(
      imageData: imageData ?? this.imageData,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
