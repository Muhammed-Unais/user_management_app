import 'package:dio/dio.dart';

class AppClient {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  final dioClient = Dio(BaseOptions(baseUrl: baseUrl));
}
