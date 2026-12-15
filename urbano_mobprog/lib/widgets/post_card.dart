import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String avatarPath;
  final String postImagePath;
  final String? profileImageUrl;
  final String? imageUrl;
  final VoidCallback? onTap;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 20,
    this.hasImage = false,
    this.avatarPath = 'assets/avatars/my_pfp.png',
    this.postImagePath = 'assets/images/lisa_song.jpg',
    this.profileImageUrl,
    this.imageUrl,
    required this.date,
    this.onTap,
  });

  ImageProvider? _getAvatarImage() {
    final String effectiveAvatar =
        (profileImageUrl != null && profileImageUrl!.isNotEmpty)
            ? profileImageUrl!
            : avatarPath;

    if (effectiveAvatar.isEmpty) {
      return null;
    }
    if (effectiveAvatar.startsWith('http')) {
      return NetworkImage(effectiveAvatar);
    }
    return AssetImage(effectiveAvatar);
  }

  Widget _buildPostImage() {
    final String? effectivePostImage =
        (imageUrl != null && imageUrl!.isNotEmpty)
            ? imageUrl
            : (hasImage ? postImagePath : null);

    if (effectivePostImage == null) {
      return SizedBox(height: ScreenUtil().setHeight(1));
    }

    Widget errorFallback(
        BuildContext context, Object error, StackTrace? stackTrace) {
      return Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        color: Colors.grey[300],
        child: const Icon(Icons.broken_image, color: Colors.grey),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      child: effectivePostImage.startsWith('http')
          ? Image.network(
              effectivePostImage,
              width: double.infinity,
              height: ScreenUtil().setHeight(200),
              fit: BoxFit.cover,
              semanticLabel: 'Post image',
              errorBuilder: errorFallback,
            )
          : Image.asset(
              effectivePostImage,
              width: double.infinity,
              height: ScreenUtil().setHeight(200),
              fit: BoxFit.cover,
              cacheWidth: 800,
              semanticLabel: 'Post image',
              errorBuilder: errorFallback,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider? avatarImage = _getAvatarImage();

    return InkWell(
      onTap: onTap ??
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: userName,
                  postContent: postContent,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl ?? (hasImage ? postImagePath : ''),
                  profileImageUrl: profileImageUrl ?? avatarPath,
                ),
              ),
            );
          },
      child: Card(
        margin: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(18),
                    backgroundImage: avatarImage,
                    child: avatarImage == null
                        ? const Icon(Icons.person)
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              // Post content
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),

              // Post image
              _buildPostImage(),

              // Like / Comment / Share buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      print('Liked');
                    },
                    icon: const Icon(
                      Icons.thumb_up,
                      color: FB_DARK_PRIMARY,
                    ),
                    label: CustomText(
                      text: numOfLikes.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.comment,
                      color: FB_DARK_PRIMARY,
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.redo,
                      color: FB_DARK_PRIMARY,
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),

              // Comment box
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(14),
                    backgroundImage: const AssetImage('assets/avatars/my_pfp.png'),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Container(
                    padding: EdgeInsets.fromLTRB(ScreenUtil().setSp(10), 0, 0, 0),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    width: ScreenUtil().setWidth(330),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}