import 'package:user_management_app/model/user.dart';

abstract class UserRepositories {
  Future<List<User>> getUsers();
}
