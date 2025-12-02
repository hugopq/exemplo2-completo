import 'package:flutter/material.dart';

class AllUsersCard extends StatelessWidget {
  final Function() update;
  const AllUsersCard({super.key, required this.update});

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: Colors.amber[200],
      child: ListTile(
        onTap: update,
        title: Text(
          "Todos os Utilizadores",
          style: const TextStyle(
            fontSize: 18,
            color: Colors.red,
          ),
        ),
        leading: const Icon(Icons.people),
      ),
    );
  }
}
