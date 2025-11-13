import 'package:flutter/material.dart';
import 'package:playground/animations/hero_animation/hero_extension.dart';
import 'package:playground/animations/hero_animation/user_model.dart';

class UserDetailsPage extends StatelessWidget {
  final UserModel user;
  const UserDetailsPage({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.icon, style: TextStyle(fontSize: 30)).withHeroTag(user.icon),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              user.name,
              style: TextStyle(fontSize: 20),
            ).withHeroTag(user.name),
            Text(
              user.age.toString(),
              style: TextStyle(fontSize: 20),
            ).withHeroTag(user.age),
          ],
        ),
      ),
    );
  }
}
