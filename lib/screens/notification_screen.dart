import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, String>> notifications = [
    {
      'name': 'John Smith',
      'post': 'Liked your post',
      'description': '2 minutes ago',
    },
    {
      'name': 'Maria Santos',
      'post': 'Commented on your post',
      'description': '5 minutes ago',
    },
    {
      'name': 'Kevin Reyes',
      'post': 'Shared your post',
      'description': '10 minutes ago',
    },
    {
      'name': 'Angela Cruz',
      'post': 'Liked your photo',
      'description': '15 minutes ago',
    },
    {
      'name': 'Mark Garcia',
      'post': 'Started following you',
      'description': '20 minutes ago',
    },
    {
      'name': 'Sofia Lopez',
      'post': 'Commented on your photo',
      'description': '30 minutes ago',
    },
    {
      'name': 'Daniel Torres',
      'post': 'Liked your post',
      'description': '1 hour ago',
    },
    {
      'name': 'Ella Ramos',
      'post': 'Mentioned you in a comment',
      'description': '2 hours ago',
    },
    {
      'name': 'Joshua Flores',
      'post': 'Shared your post',
      'description': '3 hours ago',
    },
    {
      'name': 'Nicole Mendoza',
      'post': 'Started following you',
      'description': '4 hours ago',
    },
    {
      'name': 'Patrick Lim',
      'post': 'Liked your photo',
      'description': '5 hours ago',
    },
    {
      'name': 'Camille Garcia',
      'post': 'Commented on your post',
      'description': '6 hours ago',
    },
    {
      'name': 'Ryan Dela Cruz',
      'post': 'Liked your post',
      'description': '7 hours ago',
    },
    {
      'name': 'Bea Fernandez',
      'post': 'Started following you',
      'description': '8 hours ago',
    },
    {
      'name': 'Carlo Bautista',
      'post': 'Shared your photo',
      'description': '9 hours ago',
    },
    {
      'name': 'Mikaela Perez',
      'post': 'Mentioned you',
      'description': '10 hours ago',
    },
    {
      'name': 'Nathan Villanueva',
      'post': 'Liked your post',
      'description': 'Yesterday',
    },
    {
      'name': 'Isabella Torres',
      'post': 'Commented on your photo',
      'description': 'Yesterday',
    },
    {
      'name': 'Gabriel Castillo',
      'post': 'Started following you',
      'description': 'Yesterday',
    },
    {
      'name': 'Chloe Aquino',
      'post': 'Shared your post',
      'description': 'Yesterday',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return Column(
            children: [
              CustomInfo(
                name: notification['name']!,
                post: notification['post']!,
                description: notification['description']!,
                image: notification['image'],
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
