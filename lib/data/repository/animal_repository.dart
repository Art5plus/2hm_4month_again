import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class AnimalRepository {
  final Dio _dio = Dio();

  AnimalRepository() {
    _dio.interceptors.add(TalkerDioLogger());
  }

  Future<String> getCatImage() async {
    final Response response = await _dio.get(
      'https://api.thecatapi.com/v1/images/search',
    );

    return response.data.first['url'];
  }
}