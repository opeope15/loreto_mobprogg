import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loreto_mobprog/constants.dart';
import 'package:loreto_mobprog/widgets/custom_text.dart';
import 'package:loreto_mobprog/widgets/post_image.dart';
import 'package:loreto_mobprog/widgets/profile_avatar.dart';
import 'package:loreto_mobprog/widgets/like_button.dart';
import 'package:loreto_mobprog/widgets/comment_button.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final String avatarImage; // asset path or network URL (empty = fallback)
  final int numOfLikes;
  final bool hasPlaceholder; // shows a placeholder box instead of a photo
  final String? imagePath; // optional real image from assets

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.avatarImage = '',
    this.numOfLikes = 0,
    this.hasPlaceholder = false,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ProfileAvatar(
                  radius: 20,
                  imagePath: avatarImage.isNotEmpty
                      ? avatarImage
                      : profileImageFor(userName),
                ),
                SizedBox(width: screenUtilWidth),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: screenUtilFontUserNameSize,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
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
                          size: screenUtilIconSize,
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

            // Post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            // Post Image / Placeholder (optional)
            if (hasPlaceholder)
              SizedBox(
                width: double.infinity,
                height: ScreenUtil().setHeight(250),
                child: const Placeholder(),
              )
            else if (imagePath != null)
              PostImage(imagePath: imagePath),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LikeButton(
                  numberOfLikes: numOfLikes,
                  onPressed: () {
                    // Like button action
                  },
                ),
                CommentButton(
                  onPressed: () {
                    // Comment button action
                  },
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.redo, color: fbDarkPrimary),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                  ),
                ),
              ],
            ),

            Row(
              children: [
                const ProfileAvatar(
                  radius: 15,
                  imagePath: 'assets/images/chris_dp.jpg',
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setWidth(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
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
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            CustomText(
              text: 'View all comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
