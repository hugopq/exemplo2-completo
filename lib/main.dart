import 'package:exemplo2/screens/loading.dart';
import 'package:exemplo2/screens/posts.dart';
import 'package:exemplo2/screens/users.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      initialRoute: "/",
      routes: {
        "/": (context) => Loading(),
        "/Posts": (context) => Posts(),
        "/SetUser": (context) => Users(),
      },
    ),
  );
}
