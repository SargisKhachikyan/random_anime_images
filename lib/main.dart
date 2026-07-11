import 'package:api_image_project/data/services/image_api_service.dart/image_api_service.dart';
import 'package:api_image_project/data/services/image_data_base/image_data_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:api_image_project/data/repository/image_repository.dart';
import 'package:api_image_project/presentation/screens/main_screen/my_home_page.dart';
import 'package:api_image_project/presentation/state/bloc/image_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ImageDataBase.initDb();
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => ImageBloc(ImageRepository(ImageApiService())),
        child: const MyHomePage(),
      ),
    );
  }
}
