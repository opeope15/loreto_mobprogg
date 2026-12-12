import 'package:material_ui/material_ui.dart';

// App name
const String appName = 'Facebook';

// Name shown on the profile screen and its AppBar title (change to your name)
const String profileName = 'Christopher Loreto';

// Color palette - based on the Facebook website
const Color fbPrimary = Color(0xFF1877F2); // Facebook Blue
const Color fbSecondary = Color(0xFF166FE5); // Darker blue (button hover)
const Color fbDarkPrimary = Color(0xFF65676B); // Secondary text / action icons
const Color fbLightPrimary = Color(0xFFE7F3FF); // Light blue highlight
const Color fbTextColorWhite = Color(0xFFF0F2F5); // Page background gray

// Profile pictures (all inside assets/images/)
const String defaultProfilePic = 'assets/images/default_pic.jpg';

// Returns the profile picture path for a given user name.
String profileImageFor(String name) {
  switch (name) {
    case 'Steve Rogers':
      return 'assets/images/avatar.jpg';
    case 'Tony Stark':
      return 'assets/images/tony_dp.jpg';
    case 'Doctor Dum':
      return 'assets/images/doctor_dp.jpg';
    case 'Hulk':
      return 'assets/images/hulk_dp.jpg';
    case 'Natasha Romanoff':
      return 'assets/images/natasha_dp.jpg';
    case 'Bruce Banner':
      return 'assets/images/bruce_dp.jpg';
    case 'Thor Odinson':
      return 'assets/images/thor_dp.jpg';
    case 'Peter Parker':
      return 'assets/images/peter_dp.jpg';
    case 'Wanda Maximoff':
      return 'assets/images/wanda_dp.jpg';
    case 'Carol Danvers':
      return 'assets/images/carol_dp.jpg';
    default:
      return defaultProfilePic;
  }
}
