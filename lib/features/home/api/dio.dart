import 'package:dio/dio.dart';
import 'package:noteit/features/home/api/products_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.escuelajs.co/api/v1/',
      connectTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<ProductsModel>> fetchProduct() async {
    try {
      final response = await _dio.get('products');
      final List data = response.data;

      return data
          .map((json) => ProductsModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}
