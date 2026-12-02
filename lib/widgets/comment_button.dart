import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loreto_mobprog/constants.dart';
import 'package:loreto_mobprog/widgets/custom_text.dart';

class CommentButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const CommentButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.comment, color: fbDarkPrimary),
      label: CustomText(
        text: 'Comment',
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }
}
