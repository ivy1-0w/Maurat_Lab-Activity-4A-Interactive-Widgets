
import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: ListView(
        children: const [
          // POST 1
          PostCard(
            userName: 'Ivy Joyce Maurat',
            profileImage: 'assets/images/ivy.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'NU! LETS GO!',
            date: 'November 21, 2026',
            numOfLikes: 10,
            hasImage: true,
            postImage: 'assets/images/Champion.png',
          ),

          // POST 2
          PostCard(
            userName: 'Robrich Cunanan',
            profileImage: 'assets/images/rob.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Freaky Friday!',
            date: 'November 20, 2026',
            numOfLikes: 5,
            hasImage: true,
            postImage: 'assets/images/owl.jpg',
          ),

          // POST 3
          PostCard(
            userName: 'Rogine Elivera',
            profileImage: 'assets/images/rogine.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Enjoying the day!',
            date: 'November 19, 2026',
            numOfLikes: 15,
            hasImage: true,
            postImage: 'assets/images/dagat.jpg',
          ),

          // POST 4
          PostCard(
            userName: 'Rogine Elivera',
            profileImage: 'assets/images/rogine.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Good vibes only!',
            date: 'November 18, 2026',
            numOfLikes: 20,
            hasImage: false,
          ),

          // POST 5
          PostCard(
            userName: 'Rogine Elivera',
            profileImage: 'assets/images/rogine.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Making memories!',
            date: 'November 17, 2026',
            numOfLikes: 12,
            hasImage: true,
            postImage: 'assets/images/memories.jpg',
          ),

          // POST 6
          PostCard(
            userName: 'Rogine Elivera',
            profileImage: 'assets/images/rogine.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Have a wonderful day!',
            date: 'November 16, 2026',
            numOfLikes: 18,
            hasImage: false,
          ),

          // POST 7
          PostCard(
            userName: 'EJ Rosales',
            profileImage: 'assets/images/Ej.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Keep smiling!',
            date: 'November 15, 2026',
            numOfLikes: 8,
            hasImage: false,
          ),

          // POST 8
          PostCard(
            userName: 'EJ Rosales',
            profileImage: 'assets/images/Ej.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Another great day!',
            date: 'November 14, 2026',
            numOfLikes: 14,
            hasImage: true,
            postImage: 'assets/images/ming.jpg',
          ),

          // POST 9
          PostCard(
            userName: 'Denmark Belleza',
            profileImage: 'assets/images/denmark.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Enjoy every moment!',
            date: 'November 13, 2026',
            numOfLikes: 9,
            hasImage: false,
          ),

          // POST 10
          PostCard(
            userName: 'Denmark Belleza',
            profileImage: 'assets/images/denmark.jpg',
            currentUserImage: 'assets/images/ivy.jpg',
            postContent: 'Stay positive!',
            date: 'November 12, 2026',
            numOfLikes: 16,
            hasImage: false,
          ),
        ],
      ),
    );
  }
}
