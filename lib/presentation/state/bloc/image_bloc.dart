import 'dart:async';

import 'package:api_image_project/data/repository/image_repository.dart';
import 'package:api_image_project/presentation/state/bloc/image_event.dart';
import 'package:api_image_project/presentation/state/bloc/image_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  final ImageRepository repository;

  Timer? timer;

  ImageBloc(this.repository) : super(ImageState()) {
    on<LoadImageEvent>(_loadImages);
  }

  Future<void> _loadImages(
    LoadImageEvent event,
    Emitter<ImageState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final imageData = await repository.getImage();

    emit(
      ImageState(
        imageData: imageData,
        isLoading: false, 
      ),
    );
  }
}
