import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:loreto_mobprog/constants.dart';
import 'package:loreto_mobprog/widgets/custom_text.dart';
import 'package:loreto_mobprog/widgets/profile_avatar.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
    this.postLabel = 'Post: ',
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage; // asset path or network URL (empty = fallback)
  final String postLabel; // text before the post line (use '' for About)

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          ProfileAvatar(
            radius: 22,
            imagePath: avatarImage.isNotEmpty
                ? avatarImage
                : profileImageFor(name),
          ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: '$postLabel$post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
