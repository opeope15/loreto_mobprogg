import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Post photo. Works with an asset path or a network URL.
/// Shows nothing when the value is empty, and a placeholder if it fails to load.
class PostImage extends StatelessWidget {
  final String? imagePath;

  const PostImage({super.key, this.imagePath});

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final Widget fallback = SizedBox(
      width: double.infinity,
      height: ScreenUtil().setHeight(250),
      child: const Placeholder(),
    );

    if (imagePath!.startsWith('http')) {
      return Image.network(
        imagePath!,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }

    return Image.asset(
      imagePath!,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}
