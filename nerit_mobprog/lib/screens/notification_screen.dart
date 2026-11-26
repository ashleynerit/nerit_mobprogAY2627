import '../widgets/notification.dart' as notif;
import '../constants.dart';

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
      child: const Column(
        children: [
          notif.Notification(
            name: 'Prince Lomeo Alfanta and 7 others',
            post: 'Post',
            description: 'Liked your post.',
          ),
          notif.Notification(
            name: 'Winter Aconite Alfanta',
            post: 'Post',
            description: 'Commented on your post.',
          ),
          notif.Notification(
            name: 'Ashery Nicole Eleazar',
            post: 'Post',
            description: 'Liked your post.',
          ),
          Divider(),
        ],
      ),
    );
  }
}
