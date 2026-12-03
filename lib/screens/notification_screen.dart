import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Bawat notification: [name, avatarAsset, post, description]
  final List<List<String>> _items = [
    ['Maria Santos', 'assets/images/profile1.png', 'Photo', 'Added a new photo.'],
    ['Juan Dela Cruz', 'assets/images/profile_jon.png', 'Status', 'Updated his status.'],
    ['Angela Reyes', 'assets/images/profile2.png', 'Video', 'Shared a video.'],
    ['Mark Bautista', 'assets/images/profile3.png', 'Photo', 'Tagged you in a photo.'],
    ['Kyla Mendoza', 'assets/images/profile4.png', 'Story', 'Posted a new story.'],
    ['Paolo Garcia', 'assets/images/profile_jon.png', 'Status', 'Commented on your post.'],
    ['Bea Villanueva', 'assets/images/profile5.png', 'Event', 'Invited you to an event.'],
    ['Carlo Ramos', 'assets/images/profile6.png', 'Photo', 'Liked your photo.'],
    ['Jasmine Cruz', 'assets/images/profile7 2.png', 'Video', 'Uploaded a new video.'],
    ['Rico Aquino', 'assets/images/profile1.png', 'Status', 'Shared your post.'],
    ['Lea Navarro', 'assets/images/profile2.png', 'Story', 'Replied to your story.'],
    ['Dennis Flores', 'assets/images/profile3.png', 'Photo', 'Added a new photo.'],
    ['Trisha Lopez', 'assets/images/profile4.png', 'Event', 'Is going to an event.'],
    ['Miguel Castro', 'assets/images/profile_jon.png', 'Status', 'Mentioned you in a post.'],
    ['Nina Torres', 'assets/images/profile5.png', 'Video', 'Shared a video.'],
    ['Joshua Rivera', 'assets/images/profile6.png', 'Photo', 'Tagged you in a photo.'],
    ['Camille Diaz', 'assets/images/profile7 2.png', 'Story', 'Posted a new story.'],
    ['Ethan Morales', 'assets/images/profile1.png', 'Status', 'Liked your comment.'],
    ['Sofia Herrera', 'assets/images/profile2.png', 'Photo', 'Added a new photo.'],
    ['Lance Ocampo', 'assets/images/profile3.png', 'Event', 'Invited you to a group.'],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _items.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final item = _items[index];
          return notif.Notification(
            name: item[0],
            avatarAsset: item[1],
            post: item[2],
            description: item[3],
          );
        },
      ),
    );
  }
}