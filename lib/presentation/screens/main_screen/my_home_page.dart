import 'package:api_image_project/presentation/screens/main_screen/widgets/image_card.dart';
import 'package:api_image_project/presentation/state/bloc/image_bloc.dart';
import 'package:api_image_project/presentation/state/bloc/image_event.dart';
import 'package:api_image_project/presentation/state/bloc/image_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<ImageBloc>(context).add(LoadImageEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Random Image"),
      ),
      body: Center(
        child: BlocBuilder<ImageBloc, ImageState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const CircularProgressIndicator();
            }
            return ImageCard(imageData: state.imageData!);
          },
        ),
      ),
    );
  }
}
