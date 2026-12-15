import '../widgets/custom_info.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});
 
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}
 
class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _data = [
    {
      'name': 'Test',
      'post': 'Post',
      'description': 'Description',
    },
    {
      'name': 'Friend Request',
      'imageUrl': 'assets/avatars/2.png',
      'post': 'Post',
      'description': 'Robert Pattinson Added you',
    },
    {
      'name': 'Capstone',
      'post': 'Post',
      'description': 'Congratulations on your successful completion!',
    },
    {
      'name': '12.12 Sale',
      'post': 'Post',
      'description': 'Enjoy up to 70% off',
    },
    ...List<Map<String, String>>.generate(
      16,
      (i) => {
        'name': 'Test ${i + 5}',
        'post': 'Post',
        'description': 'Description ${i + 5}',
      },
    ),
  ];
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: _data.length + 1, // +1 for the Divider at the end
        itemBuilder: (context, index) {
          if (index == _data.length) {
            return const Divider();
          }
          final item = _data[index];
          return notif.CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            imageUrl: item['imageUrl'],
          );
        },
      ),
    );
  }
}
