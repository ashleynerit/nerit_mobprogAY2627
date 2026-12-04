import '../widgets/custom_info.dart' as notif;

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
          notif.CustomInformation(
            name: 'Prince Lomeo Alfanta and 9 others',
            profileImage: 'assets/images/lomeo.jpg',
            post: 'Hi, guys like4like mga ropa ko jan',
            description: 'Liked your post.',
          ),
          notif.CustomInformation(
            name: 'Prince Lomeo Alfanta',
            profileImage: 'assets/images/lomeo.jpg',
            post: 'misyu bbqng maarte',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Art Vincent Alfanta',
            profileImage: 'assets/images/art.jpg',
            post: 'my pretty mowmy',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Clane Nathan Alfanta',
            profileImage: 'assets/images/clane.jpg',
            post: 'vivian',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Crane Ethan Alfanta',
            profileImage: 'assets/images/crane.jpg',
            post: 'baby',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Prince Larry Alfanta',
            profileImage: 'assets/images/larry.jpg',
            post: 'mi amore',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Randell Shan Alfanta',
            profileImage: 'assets/images/randell.jpg',
            post: 'misyu bbqng maarte',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Hans Gabriel Alfanta',
            profileImage: 'assets/images/gab.jpg',
            post: 'tulog na',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Winter Aconite Alfanta',
            profileImage: 'assets/images/aconite.jpg',
            post: 'So pretty, Ashy!!',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Ashery Nicole Eleazar',
            profileImage: 'assets/images/ashy.jpg',
            post: 'Parang mabait lang, @Winter Aconite Alfanta',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Prince Lomeo Alfanta',
            profileImage: 'assets/images/lomeo.jpg',
            post: 'pobla with mga ropa @Ivan Ruiz @Lance Tyson Ortiz @Heidian Del Mundo',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Art Vincent Alfanta',
            profileImage: 'assets/images/art.jpg',
            post: 'Happy anniversary, mahal ko! @Alliana Reese Javier',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Clane Nathan Alfanta',
            profileImage: 'assets/images/clane.jpg',
            post: '@Vivian Paige Riguella, abs ko o pwet ko?',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Crane Ethan Alfanta',
            profileImage: 'assets/images/crane.jpg',
            post: 'Cyle Rigel',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Prince Larry Alfanta',
            profileImage: 'assets/images/larry.jpg',
            post: 'Sponty Siargao with my adi',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Randell Shan Alfanta',
            profileImage: 'assets/images/randell.jpg',
            post: 'City of Love with my love',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Hans Gabriel Alfanta',
            profileImage: 'assets/images/gab.jpg',
            post: 'Shea and Darvin\'s first day at school',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Winter Aconite Alfanta',
            profileImage: 'assets/images/aconite.jpg',
            post: 'Alexa play Merry Christmas Please Don\'t Call',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Ashery Nicole Eleazar',
            profileImage: 'assets/images/ashy.jpg',
            post: 'Ikakalat ko talagang mahilig ka sa kalbo @Winter Aconite Alfanta',
            description: 'Posted a photo.',
          ),

          Divider(),
        ],
      ),
    );
  }
}
