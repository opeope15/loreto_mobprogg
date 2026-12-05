import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:loreto_mobprog/constants.dart';
import 'package:loreto_mobprog/widgets/custom_text.dart';
import 'package:loreto_mobprog/widgets/profile_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      padding: EdgeInsets.all(ScreenUtil().setSp(20)),
      child: Column(
        children: [
          SizedBox(height: ScreenUtil().setHeight(20)),
          const ProfileAvatar(radius: 50),
          SizedBox(height: ScreenUtil().setHeight(12)),
          CustomText(
            text: 'Your Name',
            fontSize: ScreenUtil().setSp(22),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: ScreenUtil().setHeight(4)),
          CustomText(
            text: 'Welcome to $appName!',
            fontSize: ScreenUtil().setSp(13),
            color: fbSecondary,
          ),
        ],
      ),
    );
  }
}
