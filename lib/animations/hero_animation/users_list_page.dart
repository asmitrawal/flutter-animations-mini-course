import 'package:flutter/material.dart';
import 'package:playground/animations/hero_animation/hero_extension.dart';
import 'package:playground/animations/hero_animation/user_details_page.dart';
import 'package:playground/animations/hero_animation/user_model.dart';

class UsersListPage extends StatefulWidget {
  const UsersListPage({super.key});

  @override
  State<UsersListPage> createState() => _UsersListPageState();
}

class _UsersListPageState extends State<UsersListPage> {
  List<UserModel> users = [
    UserModel(name: "Aayush", icon: "🙋‍♂️", age: 23),
    UserModel(name: "Anil", icon: "🫃", age: 22),
    UserModel(name: "Samman", icon: "🧑‍🦯", age: 21),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users'), centerTitle: true),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.white10),
        child: ListView(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          children: users.map((user) {
            return ListTile(
              title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold)).withHeroTag(user.name),
              subtitle: Text(user.age.toString()).withHeroTag(user.age),
              leading: Text(user.icon, style: const TextStyle(fontSize: 30)).withHeroTag(user.icon),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => UserDetailsPage(user: user))),
            );
          }).toList(),
        ),
      ),
    );
  }
}
