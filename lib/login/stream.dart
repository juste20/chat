import 'package:flutter/material.dart';
import 'package:chat/models/user.dart';
// import 'package:chat/views/user_infos.dart';
import 'package:chat/login/advanced.dart';

class UserList extends StatefulWidget {
  const UserList({super.key});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  List<User> users = [
    User(
      fname: 'Andrew',
      lname: 'Jones',
      email: 'andrew.jones@gmail.com',
      title: 'Stream test account',
      imageUrl:
          "https://i.pinimg.com/736x/1a/4f/e8/1a4fe8c1ab2694ef91d02fa8ea5753d5.jpg",
    ),
    User(
      fname: 'Bryce',
      lname: 'Mosley',
      email: 'bryce.mosley@gmail.com',
      title: 'Stream test account',
      imageUrl:
          "https://i.pinimg.com/736x/6f/d8/84/6fd88497512bad34ddf8289033d1ab31.jpg",
    ),
    User(
      fname: 'Donal',
      lname: 'Lundee Jr.',
      email: 'donal.lundee.jr@gmail.com',
      title: 'Stream test account',
      imageUrl:
          "https://i.pinimg.com/736x/2e/44/af/2e44aff130658e45a10258310c93ffc7.jpg",
    ),
    User(
      fname: 'Hanako',
      lname: 'Arasaka',
      email: 'hanako.arasaka@gmail.com',
      title: 'Stream test account',
      imageUrl:
          "https://i.pinimg.com/736x/6e/ae/57/6eae5711d2594376333d992dc65a8244.jpg",
    ),
    User(
      fname: 'Johnny',
      lname: 'Silverhand',
      email: 'johnny.silverhand@gmail.com',
      title: 'Stream test account',
      imageUrl:
          "https://i.pinimg.com/736x/b6/bd/f2/b6bdf26e340db93bf908e214bfc53522.jpg",
    ),
  ];

  Widget myContent(User std) => Container(
    margin: const EdgeInsets.symmetric(vertical: 5),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey, width: 1),
      borderRadius: BorderRadius.horizontal(),
    ),
    child: ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(
          std.imageUrl ??
              "https://i.pinimg.com/736x/7e/d6/5a/7ed65a934c44e7486ba52a5c813b45b8.jpg",
        ),
        radius: 30,
      ),
      title: Text('${std.fname} ${std.lname}'),
      subtitle: Text(std.title),
      trailing: Icon(Icons.arrow_forward),
      // onTap: () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(builder: (context) => UserInfos(user: std)),
      //   );
      // },
    ),
  );

  @override
  Widget build(BuildContext context) {
    var listView = ListView(
      padding: EdgeInsets.symmetric(horizontal: 20),
      children: users.map((user) {
        return myContent(user);
      }).toList(),
    );
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 120, // 🔥 garde la hauteur fixe
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
        title: Center(
          // centre verticalement la Column
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.jpg', height: 40),
              const SizedBox(height: 5),
              const Text(
                'Welcome to Stream Chat',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              const Text(
                'Select a user to try the Android SDK:',
                style: TextStyle(color: Colors.black, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      body: listView,
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginForm()),
            );
          },
          child: Row(
            children: [
              Icon(Icons.settings),
              SizedBox(width: 8),
              Text(
                'Advanced options',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
