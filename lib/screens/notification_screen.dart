import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:loreto_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications
  final List<Map<String, String>> _notifications = const [
    {
      'name': 'Doctor Dum',
      'post': 'Yare kayo sakin',
      'description': 'liked your post',
    },
    {
      'name': 'Hulk',
      'post': 'hahahah rawwwr',
      'description': 'commented on your post',
    },
    {
      'name': 'Steve Rogers',
      'post': 'Avengers Assemble',
      'description': 'shared your post',
    },
    {
      'name': 'Tony Stark',
      'post': 'Iron Man',
      'description': 'liked your photo',
    },
    {
      'name': 'Natasha Romanoff',
      'post': 'Deadline Day',
      'description': 'commented on your post',
    },
    {
      'name': 'Bruce Banner',
      'post': 'Kalma Lang',
      'description': 'liked your post',
    },
    {
      'name': 'Thor Odinson',
      'post': 'Kape Muna',
      'description': 'tagged you in a post',
    },
    {
      'name': 'Peter Parker',
      'post': 'Friendly Neighbor',
      'description': 'liked your comment',
    },
    {
      'name': 'Wanda Maximoff',
      'post': 'Pagpapatawad',
      'description': 'replied to your comment',
    },
    {
      'name': 'Carol Danvers',
      'post': 'EDSA Traffic',
      'description': 'shared your post',
    },
    {
      'name': 'Clint Barton',
      'post': 'Archery Club',
      'description': 'invited you to an event',
    },
    {
      'name': 'Sam Wilson',
      'post': 'Morning Flight',
      'description': 'liked your post',
    },
    {
      'name': 'Bucky Barnes',
      'post': 'Throwback Thursday',
      'description': 'commented on your photo',
    },
    {
      'name': 'Scott Lang',
      'post': 'Small Wins',
      'description': 'liked your post',
    },
    {
      'name': 'Hope van Dyne',
      'post': 'Lab Update',
      'description': 'tagged you in a photo',
    },
    {
      'name': 'Stephen Strange',
      'post': 'Time Out',
      'description': 'shared your post',
    },
    {
      'name': 'T\'Challa',
      'post': 'Wakanda Forever',
      'description': 'liked your post',
    },
    {
      'name': 'Shuri',
      'post': 'New Gadget',
      'description': 'commented on your post',
    },
    {
      'name': 'Nick Fury',
      'post': 'Team Meeting',
      'description': 'mentioned you in a comment',
    },
    {
      'name': 'Maria Hill',
      'post': 'Weekly Report',
      'description': 'liked your comment',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInfo(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            avatarImage: item['image'] ?? '',
          );
        },
      ),
    );
  }
}
