import '../widgets/notification.dart' as notif;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          notif.Notification(
            name: 'Prince Lomeo Alfanta and 7 others',
            profileImage: 'assets/images/lomeo.jpg',
            post: 'Hi, guys like4like mga ropa ko jan',
            description: 'Liked your post.',
          ),
          notif.Notification(
            name: 'Prince Lomeo Alfanta',
            profileImage: 'assets/images/lomeo.jpg',
            post: 'misyu bbqng maarte',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Art Vincent Alfanta',
            profileImage: 'assets/images/art.jpg',
            post: 'my pretty mowmy',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Clane Nathan Alfanta',
            profileImage: 'assets/images/clane.jpg',
            post: 'vivian',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Crane Ethan Alfanta',
            profileImage: 'assets/images/crane.jpg',
            post: 'baby',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Prince Larry Alfanta',
            profileImage: 'assets/images/larry.jpg',
            post: 'mi amore',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Randell Shan Alfanta',
            profileImage: 'assets/images/randell.jpg',
            post: 'misyu bbqng maarte',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Hans Gabriel Alfanta',
            profileImage: 'assets/images/gab.jpg',
            post: 'tulog na',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Winter Aconite Alfanta',
            profileImage: 'assets/images/aconite.jpg',
            post: 'So pretty, Ashy!!',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Ashery Nicole Eleazar',
            profileImage: 'assets/images/ashy.jpg',
            post: 'Parang mabait lang, @Winter Aconite Alfanta',
            description: 'Posted a photo.',
          ),
          notif.Notification(
            name: 'Winter Aconite Alfanta',
            profileImage: 'assets/images/aconite.jpg',
            post: 'Friend',
            description: 'Accepted your friend request.',
          ),
          Divider(),
        ],
      ),
    );
  }
}
