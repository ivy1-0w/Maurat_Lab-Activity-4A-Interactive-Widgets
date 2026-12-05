
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;

  // All photos used in your posts
  final List<String> postedPhotos = [
    'assets/images/Champion.png',
    'assets/images/ming.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            Expanded(
              child: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // COVER PHOTO
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              SizedBox(
                                height: 200.h,
                                width: double.infinity,
                                child: Image.asset(
                                  'assets/images/ming.jpg',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey.shade300,
                                      child: const Icon(
                                        Icons.broken_image,
                                        size: 50,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              // PROFILE PICTURE
                              Positioned(
                                bottom: -48,
                                left: 20.w,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: CircleAvatar(
                                    radius: 48.w,
                                    backgroundColor: Colors.grey.shade200,
                                    backgroundImage: const AssetImage(
                                      'assets/images/ivy.jpg',
                                    ),
                                  ),
                                ),
                              ),

                              // COVER CAMERA ICON
                              Positioned(
                                bottom: 10,
                                right: 15,
                                child: CircleAvatar(
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: Colors.black,
                                    size: 20.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 60.h),

                          // PROFILE INFORMATION
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomFont(
                                  text: 'Ivy Joyce Maurat',
                                  fontSize: 23.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),

                                SizedBox(height: 8.h),

                                Row(
                                  children: [
                                    CustomFont(
                                      text: '1.2k Followers',
                                      fontSize: 14.sp,
                                      color: Colors.grey.shade700,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    SizedBox(width: 12.w),
                                    CustomFont(
                                      text: '500 Following',
                                      fontSize: 14.sp,
                                      color: Colors.grey.shade700,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ],
                                ),

                                SizedBox(height: 15.h),

                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomButton(
                                        buttonName: isFollowing
                                            ? 'Following'
                                            : 'Follow',
                                        onPressed: () {
                                          setState(() {
                                            isFollowing = !isFollowing;
                                          });
                                        },
                                      ),
                                    ),
                                    SizedBox(width: 10.w),
                                    Expanded(
                                      child: CustomButton(
                                        buttonName: 'Message',
                                        backgroundColor:
                                            Colors.grey.shade300,
                                        textColor: Colors.black,
                                        onPressed: () {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Message button tapped',
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 15.h),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // STICKY PROFILE TABS
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: _ProfileTabDelegate(
                        TabBar(
                          indicatorColor: FB_PRIMARY,
                          labelColor: FB_PRIMARY,
                          unselectedLabelColor: Colors.grey,
                          tabs: const [
                            Tab(text: 'Posts'),
                            Tab(text: 'About'),
                            Tab(text: 'Photos'),
                          ],
                        ),
                      ),
                    ),
                  ];
                },

                // TAB CONTENT
                body: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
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
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        CustomInfo(
          name: 'Bio',
          post: 'Exodus 14:!4',
          description: 'Shared with Public',
        ),
        CustomInfo(
          name: 'Education',
          post: 'National University',
          description: 'Studied at',
        ),
        CustomInfo(
          name: 'Location',
          post: 'Tondo Manila',
          description: 'Lives in',
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.builder(
      padding: EdgeInsets.all(10.w),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: postedPhotos.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            postedPhotos[index],
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey.shade200,
                child: const Icon(
                  Icons.broken_image,
                  size: 35,
                  color: Colors.grey,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// Sticky TabBar delegate
class _ProfileTabDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _ProfileTabDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant _ProfileTabDelegate oldDelegate) {
    return oldDelegate.tabBar != tabBar;
  }
}

