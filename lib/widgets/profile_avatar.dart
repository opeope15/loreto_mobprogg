import 'package:material_ui/material_ui.dart';
import 'package:loreto_mobprog/constants.dart';

/// Circular profile picture.
/// Works with an asset path ('assets/images/...') or a network URL ('https://...').
/// If the value is empty or the image fails to load, it falls back to the default picture.
class ProfileAvatar extends StatelessWidget {
  final double radius;
  final String imagePath;

  const ProfileAvatar({
    super.key,
    this.radius = 20,
    this.imagePath = 'assets/images/avatar.jpg',
  });

  @override
  Widget build(BuildContext context) {
    final String path = imagePath.trim().isEmpty
        ? defaultProfilePic
        : imagePath;
    final double size = radius * 2;

    final Widget fallback = Image.asset(
      defaultProfilePic,
      width: size,
      height: size,
      fit: BoxFit.cover,
    );

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: path.startsWith('http')
            ? Image.network(
                path,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => fallback,
              )
            : Image.asset(
                path,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => fallback,
              ),
      ),
    );
  }
}
