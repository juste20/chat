import 'package:flutter/material.dart';
import 'package:chat/models/user.dart';

class ProfilScreen extends StatelessWidget {
  final User user;

  const ProfilScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Nom: ${user.fname} ${user.lname}'),
            Text('Email: ${user.email}'),
          ],
        ),
      ),
    );
  }
}