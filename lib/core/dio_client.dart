import 'package:dio/dio.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: 'https://taskmanager.uat-lplusltd.com',
  ),
);