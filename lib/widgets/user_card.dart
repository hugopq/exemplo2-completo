import 'package:exemplo2/data_objects/user.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final User user;
  final Function() update;
  const UserCard({super.key, required this.user, required this.update});

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: Colors.amber[200],
      child: ListTile(
        onTap: update,
        title: Text(
          "${user.name}(${user.email})",
          style: const TextStyle(
            fontSize: 18,
            color: Colors.red,
          ),
        ),
        leading: const Icon(Icons.person),
      ),
    );
  }
}
