import 'dart:convert';
import 'package:http/http.dart' as http;

class ImageApiService {
  static const String _url = 'https://api.nekosapi.com/v4/images/random';

  Future<Map<String, dynamic>> getImageData() async {
    http.Response response = await http.get(
      Uri.parse(_url),
    );

    final data = jsonDecode(response.body);

    return (data as List).first as Map<String, dynamic>;
  }
}
