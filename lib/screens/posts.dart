import 'package:exemplo2/services/globals.dart';
import 'package:exemplo2/widgets/post_card.dart';
import 'package:flutter/material.dart';

class Posts extends StatefulWidget {
  const Posts({super.key});

  @override
  State<Posts> createState() => _PostsState();
}

class _PostsState extends State<Posts> {
  Future<void> _navigateAndSelectUser() async {
    final selectedId = await Navigator.pushNamed(context, "/SetUser");
    if (selectedId != null && selectedId is int) {
      Globals.service.selectedUser = selectedId;
      await Globals.service.getPosts();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Posts"),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
      ),
      body: Column(
        children: [
          TextButton(
            onPressed: _navigateAndSelectUser,
            child: Text("Escolher Autor"),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: Globals.service.posts
                    .map(
                      (post) => PostCard(post: post),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class Posts extends StatelessWidget {
//   const Posts({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Posts"),
//         centerTitle: true,
//         backgroundColor: Colors.amber[600],
//       ),
//       body: Column(
//         children: [
//           TextButton(
//             child: Text("Escolher Autor"),
//             onPressed: () {
//               Navigator.pushNamed(context, "/SetUser");
//             },
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: Globals.service.posts
//                     .map(
//                       (post) => PostCard(post: post),
//                     )
//                     .toList(),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
