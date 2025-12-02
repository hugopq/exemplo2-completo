import 'package:exemplo2/services/globals.dart';
import 'package:exemplo2/widgets/all_users_card.dart';
import 'package:exemplo2/widgets/user_card.dart';
import 'package:flutter/material.dart';

class Users extends StatelessWidget {
  const Users({super.key});

  static void selectUser(BuildContext context, int id) {
    Navigator.pop(context, id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("O meu Blog"),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
      ),
      body: Expanded(
        child: ListView.builder(
            itemCount: Globals.service.users.length + 1,
            itemBuilder: (contex, index) {
              if (index == 0) {
                return AllUsersCard(update: () {
                  selectUser(context, 0);
                });
              } else {
                return UserCard(
                  user: Globals.service.users[index - 1],
                  update: () {
                    selectUser(context, Globals.service.users[index - 1].id);
                  },
                );
              }
            }),
      ),
    );
  }
}
