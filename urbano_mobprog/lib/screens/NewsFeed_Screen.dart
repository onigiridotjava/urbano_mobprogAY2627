import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Katelyn Urbano',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'Novemeber 20',
        ),
        NewsFeedCard(
          userName: 'Lalisa Manoban',
          postContent: '"Leave with me" Out now on all platforms!',
          numOfLikes: 200,
          hasImage: true,
          date: 'November 18',
        ),
      ],
    );
  }
}