import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// Plain data for one post (no widgets here, just values)
class _Post {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String avatarPath;
  final String postImagePath;

  const _Post({
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.hasImage = false,
    this.avatarPath = 'assets/avatars/my_pfp.png', // same default as the card
    this.postImagePath = '',
  });
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<_Post> _posts = [
    _Post(
      userName: 'Katelyn Urbano',
      postContent: 'Kamusta',
      numOfLikes: 100,
      date: 'November 20',
    ),
    _Post(
      userName: 'Lalisa Manoban',
      postContent: '"Leave with me" Out now on all platforms!',
      numOfLikes: 10000,
      date: 'November 18',
      hasImage: true,
      avatarPath: 'assets/avatars/lisa_pfp.png',
      postImagePath: 'assets/images/lisa_song.jpg',
    ),
    _Post(
      userName: 'Jerome Tugadi',
      postContent: 'i love nayeon',
      numOfLikes: 300,
      date: 'November 20, 2026',
      avatarPath: 'assets/avatars/2.png',
    ),
    _Post(
      userName: 'Mahathir Kusain',
      postContent: 'LF Topbox',
      numOfLikes: 70,
      date: 'November 20, 2026',
      avatarPath: 'assets/avatars/2.png',
    ),
    _Post(
      userName: 'KindleJoy',
      postContent: 'Available Scented Candles for the Holiday Season!',
      numOfLikes: 200,
      date: 'November 20, 2026',
      hasImage: true,
      avatarPath: 'assets/avatars/4.png',
      postImagePath: 'assets/images/KindleJoy.jpg',
    ),
    _Post(
      userName: 'JC Cabral',
      postContent: 'FS Xiaomi Ipad 6K',
      numOfLikes: 350,
      date: 'November 25, 2026',
      avatarPath: 'assets/avatars/1_pfp.png',
    ),
    _Post(
      userName: 'Marky Villagonzalo',
      postContent: 'LF pilot, ML epic to mythical glory',
      numOfLikes: 119,
      date: 'November 27, 2026',
      avatarPath: 'assets/avatars/2.png',
    ),
    _Post(
      userName: 'Gabo Deala',
      postContent: 'Be gentle to yourself love<3',
      numOfLikes: 150,
      date: 'November 27, 2026',
      hasImage: true,
      avatarPath: 'assets/avatars/3.png',
      postImagePath: 'assets/images/meme.png',
    ),
    _Post(
      userName: 'F1',
      postContent: "See you all at tonight's grand prix race!",
      numOfLikes: 100000,
      date: 'November 28, 2026',
      hasImage: true,
      avatarPath: 'assets/avatars/4.png',
      postImagePath: 'assets/images/f1_announcement.png',
    ),
    _Post(
      userName: 'Timosha George',
      postContent: 'I love pet alley',
      numOfLikes: 14,
      date: 'November 28, 2026',
      hasImage: true,
      avatarPath: 'assets/avatars/4.png',
      postImagePath: 'assets/images/timo.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length + 1, // +1 for the greeting at the top
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Padding(
            padding: EdgeInsets.all(10),
            child: Center(
              child: Text('Hello World!, Urbano, Katelyn Laurin!'),
            ),
          );
        }

        final post = _posts[index - 1];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          date: post.date,
          hasImage: post.hasImage,
          avatarPath: post.avatarPath,
          postImagePath: post.postImagePath,
        );
      },
    );
  }
}