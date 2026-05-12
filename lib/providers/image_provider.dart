import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:machine_test/models/image_model.dart';
import 'package:machine_test/services/api_services.dart';

final imageprovider = FutureProvider<List<ImageModel>>((ref) async {
  final apiServices = ApiServices();
  return await apiServices.fetchImages();
});
