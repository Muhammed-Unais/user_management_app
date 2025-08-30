import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:user_management_app/core/remote_service/app_client.dart';
import 'package:user_management_app/model/user.dart';
import 'package:user_management_app/repositories/user_repositories.dart';

final userRepositoryProvider = Provider<UserRepositories>((ref) {
  return UserRepositoriesImpl(AppClient());
});

class UserRepositoriesImpl implements UserRepositories {
  final AppClient _client;

  UserRepositoriesImpl(this._client);
  @override
  Future<List<User>> getUsers() async {
    try {
      final response = await _client.dioClient.get('/users');

      return (response.data as List<dynamic>)
          .map((e) => User.fromMap(e))
          .toList();
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
