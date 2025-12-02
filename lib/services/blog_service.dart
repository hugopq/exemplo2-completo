import "dart:convert";
import "package:exemplo2/data_objects/post.dart";
import "package:exemplo2/data_objects/user.dart";
import "package:http/http.dart" as http;

class BlogService {
  static const String _baseUrl = "https://jsonplaceholder.typicode.com";
  List<User> users = [];
  List<Post> posts = [];
  int selectedUser = 0;

  Future<void> getUsers() async {
    String address = "${BlogService._baseUrl}/users";

    Uri url = Uri.parse(address);
    var response = await http.get(url);

    List<dynamic> data = jsonDecode(response.body);

    users.clear();

    for (Map element in data) {
      User user = User(
        id: element["id"],
        email: element["email"],
        name: element["name"],
        userName: element["username"],
      );

      users.add(user);
    }
  }

  Future<void> getPosts() async {
    String address;
    if (selectedUser == 0) {
      address = "${BlogService._baseUrl}/posts";
    } else {
      address = "${BlogService._baseUrl}/users/$selectedUser/posts";
    }

    Uri url = Uri.parse(address);
    var response = await http.get(url);

    List<dynamic> data = jsonDecode(response.body);

    posts.clear();

    for (Map element in data) {
      Post post = Post(
        id: element["id"],
        userId: element["userId"],
        body: element["body"],
        title: element["title"],
      );
      posts.add(post);
    }
  }

  void setUser(int userId) {
    selectedUser = userId;
  }
}
