

import '../../core/dio_client.dart';

class TaskApi {
  Future<List> fetchTasks(String uid) async {
    final res = await dio.get(
      '/tasks/',
      queryParameters: {
        'user_id': uid,
        'skip': 0,
        'limit': 10,
      },
    );
    return res.data;
  }
}