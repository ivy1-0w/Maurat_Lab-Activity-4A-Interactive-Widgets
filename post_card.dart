
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String profileImage;
  final String currentUserImage;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.profileImage,
    required this.currentUserImage,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.hasImage,
    this.postImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  // ENHANCEMENT 1: Navigate to DetailScreen
  void openDetailScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: likes,
          imageUrl: widget.hasImage
              ? widget.postImage ?? ''
              : '',
          profileImageUrl: widget.profileImage,
        ),
      ),
    );
  }

  Widget buildAvatar(String path, {double size = 40}) {
    return ClipOval(
      child: Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            color: Colors.grey.shade300,
            child: const Icon(
              Icons.person,
              color: Colors.grey,
            ),
          );
        },
      ),
    );
  }

  Widget buildPostImage(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.asset(
        path,
        width: double.infinity,
        height: 250.h,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 200.h,
            width: double.infinity,
            color: Colors.grey.shade200,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.broken_image, size: 40),
                  SizedBox(height: 5),
                  Text('Image not found'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 6.h,
      ),
      elevation: 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(8.r),

        // Tap anywhere on the post to open details
        onTap: openDetailScreen,

        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // USER INFORMATION
              Row(
                children: [
                  buildAvatar(widget.profileImage),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.userName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              widget.date,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 11.sp,
                              ),
                            ),
                            SizedBox(width: 5.w),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: 13.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: 12.h),

              // POST CONTENT
              Text(
                widget.postContent,
                style: TextStyle(fontSize: 14.sp),
              ),

              // POST IMAGE
              if (widget.hasImage &&
                  widget.postImage != null &&
                  widget.postImage!.isNotEmpty) ...[
                SizedBox(height: 12.h),
                buildPostImage(widget.postImage!),
              ],

              SizedBox(height: 10.h),

              // LIKE COUNT
              Row(
                children: [
                  const Icon(
                    Icons.thumb_up,
                    color: Colors.blue,
                    size: 17,
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    '$likes',
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),

              const Divider(),

              // ACTION BUTTONS
              Row(
                children: [
                  Expanded(
                    child: TextButton.icon(
                      onPressed: toggleLike,
                      icon: Icon(
                        isLiked
                            ? Icons.thumb_up
                            : Icons.thumb_up_outlined,
                        color: isLiked
                            ? Colors.blue
                            : Colors.grey,
                        size: 18,
                      ),
                      label: Text(
                        'Like',
                        style: TextStyle(
                          color: isLiked
                              ? Colors.blue
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Comment button tapped',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.comment_outlined,
                        color: Colors.grey,
                        size: 18,
                      ),
                      label: const Text(
                        'Comment',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Share button tapped',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.share_outlined,
                        color: Colors.grey,
                        size: 18,
                      ),
                      label: const Text(
                        'Share',
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const Divider(),

              // COMMENT FIELD
              Row(
                children: [
                  buildAvatar(
                    widget.currentUserImage,
                    size: 35,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Container(
                      height: 38.h,
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius:
                            BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        'Write a comment...',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              Text(
                'View all comments',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
