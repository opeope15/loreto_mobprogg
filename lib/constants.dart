import 'package:material_ui/material_ui.dart';

// App name
const String appName = 'Facebook';

// Color palette - based on the Facebook website
const Color fbPrimary = Color(0xFF1877F2); // Facebook Blue
const Color fbSecondary = Color(0xFF166FE5); // Darker blue (button hover)
const Color fbDarkPrimary = Color(0xFF65676B); // Secondary text / action icons
const Color fbLightPrimary = Color(0xFFE7F3FF); // Light blue highlight
const Color fbTextColorWhite = Color(0xFFF0F2F5); // Page background gray

// Profile pictures (all inside assets/images/)
const String defaultProfilePic = 'assets/images/default_pic.jpg';
const String stevePic = 'assets/images/avatar.jpg'; // Steve Rogers (unchanged)
const String tonyPic = 'assets/images/tony_dp.jpg';

// Returns the profile picture path for a given user name.
String profileImageFor(String name) {
  switch (name) {
    case 'Steve Rogers':
      return stevePic;
    case 'Tony Stark':
      return tonyPic;
    default:
      return defaultProfilePic;
  }
}
