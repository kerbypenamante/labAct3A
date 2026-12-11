// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'screens/notification_screen.dart' as notifications;
import 'screens/profile_screen.dart';

void main() => runApp(const PenamanteFacebook());

class PenamanteFacebook extends StatelessWidget {
  const PenamanteFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Replication',
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/notifications': (context) =>
                const notifications.NotificationsScreen(),
            '/profile': (context) => const ProfileScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
