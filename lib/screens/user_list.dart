import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:user_management_app/providers/user_list_provider.dart';

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersProvider = ref.watch(userListProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(""),
      ),

      body: usersProvider.when(
        data: (data) {
          return ListView.separated(
            itemCount: data.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final user = data[index];
              return ListTile(title: Text("${user.name}"));
            },
          );
        },
        error: (error, stackTrace) => Text(error.toString()),
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
