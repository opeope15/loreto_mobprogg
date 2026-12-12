import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:loreto_mobprog/constants.dart';
import 'package:loreto_mobprog/widgets/custom_button.dart';
import 'package:loreto_mobprog/widgets/custom_info.dart';
import 'package:loreto_mobprog/widgets/custom_text.dart';
import 'package:loreto_mobprog/widgets/post_card.dart';
import 'package:loreto_mobprog/widgets/profile_avatar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Enhancement 1 & 2: customize these values
  static const String _followers = '1.2K';
  static const String _following = '150';

  // Profile picture and cover photo (assets). The profile picture falls back
  // to default_pic and the cover to a gray box if the file is missing.
  static const String _profilePic = 'assets/images/chris_dp.jpg';
  static const String _coverPic = 'assets/images/chris_cover.jpg';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Cover photo
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Image.asset(
                      _coverPic,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: Colors.grey[300]),
                    ),
                  ),
                  // Profile picture with camera badge
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ProfileAvatar(
                          radius: ScreenUtil().setWidth(50),
                          imagePath: _profilePic,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: reuse the post card for the profile posts
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'merry christmas! baka may 5h ka dyan?',
          date: 'Today at 10:30 AM',
          numOfLikes: 120,
          avatarImage: _profilePic,
        ),
        PostCard(
          userName: profileName,
          postContent: 'lets go Loonie!!',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 85,
          avatarImage: _profilePic,
          imagePath: 'assets/images/profilepagepost1.jpg',
        ),
        PostCard(
          userName: profileName,
          postContent: 'pwede bang pasado nalang agad sa lahat pls',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 95,
          avatarImage: _profilePic,
        ),
      ],
    );
  }

  // Enhancement 4: About tab (edit these to your own details)
  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Student',
          description: 'Learning mobile app development',
          avatarImage: _profilePic,
          postLabel: '',
        ),
        CustomInfo(
          name: 'Education',
          post: 'College Student',
          description: 'Studying Computer Engineering',
          avatarImage: _profilePic,
          postLabel: '',
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Coding and Gaming',
          description: 'Passionate about building apps',
          avatarImage: _profilePic,
          postLabel: '',
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab using GridView
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: List<Widget>.generate(6, (index) {
        return Container(
          padding: const EdgeInsets.all(8),
          color: fbLightPrimary,
          child: Image.network(
            'https://picsum.photos/seed/photo${index + 1}/200/300',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey[300],
              child: const Icon(Icons.image_not_supported),
            ),
          ),
        );
      }),
    );
  }
}
