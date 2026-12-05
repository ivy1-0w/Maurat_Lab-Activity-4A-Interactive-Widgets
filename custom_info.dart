
import 'package:flutter/material.dart';

class CustomInfo extends StatelessWidget {
  final String description;
  final String post;
  final String name;
  final String? avatarImage;

  const CustomInfo({
    super.key,
    required this.description,
    required this.post,
    required this.name,
    this.avatarImage,
  });

  Widget buildAvatar() {
    if (avatarImage == null || avatarImage!.isEmpty) {
      return const CircleAvatar(
        backgroundColor: Colors.grey,
        child: Icon(
          Icons.person,
          color: Colors.white,
        ),
      );
    }

    return ClipOval(
      child: Image.asset(
        avatarImage!,
        width: 40,
        height: 40,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const CircleAvatar(
            backgroundColor: Colors.grey,
            child: Icon(
              Icons.person,
              color: Colors.white,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: buildAvatar(),

      title: Text(
        name,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(description),
          const SizedBox(height: 4),
          Text(
            post,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),

      trailing: const Icon(Icons.more_horiz),
    );
  }
}
