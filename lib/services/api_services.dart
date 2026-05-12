import 'package:dio/dio.dart';
import 'package:machine_test/models/image_model.dart';

class ApiServices {
  final Dio dio = Dio();

  Future<List<ImageModel>> fetchImages() async {
    final response = await dio.get('https://picsum.photos/v2/list');
    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      return data.map((json) => ImageModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load images');
    }
  }
}
