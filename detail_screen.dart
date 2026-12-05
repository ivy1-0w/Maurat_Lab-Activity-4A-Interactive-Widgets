
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  // ENHANCEMENT 3: Like button functionality
  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text(widget.userName),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // POST IMAGE
            if (widget.imageUrl.isNotEmpty)
              Image.asset(
                widget.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250.h,
                    width: double.infinity,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 45,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
              ),

            SizedBox(height: 15.h),

            // USER INFORMATION
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
              ),
              child: Row(
                children: [
                  if (widget.profileImageUrl.isNotEmpty)
                    ClipOval(
                      child: Image.asset(
                        widget.profileImageUrl,
                        width: 40.w,
                        height: 40.w,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return CircleAvatar(
                            radius: 20.r,
                            child: const Icon(Icons.person),
                          );
                        },
                      ),
                    )
                  else
                    CircleAvatar(
                      radius: 20.r,
                      child: const Icon(Icons.person),
                    ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.userName,
                          style: TextStyle(
                            fontSize: 15.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Row(
                          children: [
                            Text(
                              widget.date,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: Colors.grey,
                              ),
                            ),

                            SizedBox(width: 4.w),

                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: 16.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.more_horiz,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),

            SizedBox(height: 15.h),

            // POST CONTENT
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
              ),
              child: Text(
                widget.postContent,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
              ),
            ),

            SizedBox(height: 15.h),

            const Divider(),

            // LIKE COUNT AND BUTTONS
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
              ),
              child: Row(
                children: [
                  // LIKE BUTTON
                  Expanded(
                    child: TextButton.icon(
                      onPressed: toggleLike,
                      icon: Icon(
                        isLiked
                            ? Icons.thumb_up
                            : Icons.thumb_up_alt_outlined,
                        color: isLiked
                            ? Colors.blue
                            : Colors.grey,
                        size: 20.sp,
                      ),
                      label: Text(
                        likes == 0 ? 'Like' : '$likes',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: isLiked
                              ? Colors.blue
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ),

                  // COMMENT BUTTON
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
                      icon: Icon(
                        Icons.comment,
                        color: Colors.grey,
                        size: 17.sp,
                      ),
                      label: Text(
                        'Comment',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),

                  // SHARE BUTTON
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
                      icon: Icon(
                        Icons.share,
                        color: Colors.grey,
                        size: 17.sp,
                      ),
                      label: Text(
                        'Share',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(),
          ],
        ),
      ),
    );
  }
}
