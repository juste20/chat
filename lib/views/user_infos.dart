// import 'package:flutter/material.dart';
// import 'package:chat/models/user.dart';

// class UserInfos extends StatefulWidget {
//   final User user;

//   const UserInfos({super.key, required this.user});

//   @override
//   State<UserInfos> createState() => _UserInfosState();
// }

// class _UserInfosState extends State<UserInfos> {
//   User get user => widget.user;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // appBar: AppBar(),
//       body: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           // Image.asset(
//           // "assets/images/parfun.jpg",
//           Image.network(
//             user.imageUrl ??
//                 "https://images.unsplash.com/photo-1603705502222-4356c929be57?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fG5hdHVyZSUyMHZlcnRlfGVufDB8fDB8fHww",
//             fit: BoxFit.cover,
//             height: MediaQuery.of(context).size.height * 2 / 3,
//           ),
//           ListTile(
//             title: Text(
//               "${user.fname} ${user.lname}",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             subtitle: Text(
//               user.title,
//               style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
//             ),
//           ),
          
//         ],
//       ),
//     );
//   }
// }
