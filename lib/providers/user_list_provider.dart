import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:user_management_app/model/user.dart';
import 'package:user_management_app/repositories/user_repositories_impl.dart';

final userListProvider = FutureProvider<List<User>>((ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUsers();
});
