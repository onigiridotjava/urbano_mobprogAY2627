import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        Padding(
          padding: EdgeInsets.all(10),
          child: Center(
            child: Text('Hello World!, Urbano, Katelyn Laurin!'),
          ),
        ),
        NewsFeedCard(
          userName: 'Katelyn Urbano',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'November 20',
        ),
        NewsFeedCard(
          userName: 'Lalisa Manoban',
          postContent: '"Leave with me" Out now on all platforms!',
          date: 'November 18',
          hasImage: true,
          avatarPath: 'assets/images/lisa_pfp.png',   // her picture
        ),
      ],
    );
  }
}