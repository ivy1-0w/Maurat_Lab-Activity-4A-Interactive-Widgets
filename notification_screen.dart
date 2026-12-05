
import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: const [
          CustomInfo(
            description: 'Liked your post.',
            post: 'NU! LETS GO!',
            name: 'EJ Rosales',
            avatarImage: 'assets/images/Ej.jpg',
          ),

          Divider(),

          CustomInfo(
            description: 'Started following you.',
            post: 'You have a new follower.',
            name: 'Robrich Cunanan',
            avatarImage: 'assets/images/rob.jpg',
          ),

          Divider(),

          CustomInfo(
            description: 'Commented on your post.',
            post: 'Enjoying the day!',
            name: 'Rogine Elivera',
            avatarImage: 'assets/images/rogine.jpg',
          ),

          Divider(),
        ],
      ),
    );
  }
}
