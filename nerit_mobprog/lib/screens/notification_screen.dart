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
            name: 'Unknown',
            post: 'Hi',
            description: 'Posted a photo.',
          ),
          notif.CustomInformation(
            name: 'Prince Lomeo Alfanta',
            profileImage: 'assets/images/lomeo.jpg',
            post: 'misyu bbqng maarte',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/leticia.jpg',
          ),
          notif.CustomInformation(
            name: 'Art Vincent Alfanta',
            profileImage: 'assets/images/art.jpg',
            post: 'my pretty mowmy',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/alliana.jpg',
          ),
          notif.CustomInformation(
            name: 'Clane Nathan Alfanta',
            profileImage: 'assets/images/clane.jpg',
            post: 'vivian',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/paige.jpg',
          ),
          notif.CustomInformation(
            name: 'Crane Ethan Alfanta',
            profileImage: 'assets/images/crane.jpg',
            post: 'baby',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/euna.jpg',
          ),
          notif.CustomInformation(
            name: 'Prince Larry Alfanta',
            profileImage: 'assets/images/larry.jpg',
            post: 'mi amore',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/adi.jpg',
          ),
          notif.CustomInformation(
            name: 'Randell Shan Alfanta',
            profileImage: 'assets/images/randell.jpg',
            post: '6th',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/maye.jpg',
          ),
          notif.CustomInformation(
            name: 'Hans Gabriel Alfanta',
            profileImage: 'assets/images/gab.jpg',
            post: 'tulog na',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/hya.jpg',
          ),
          notif.CustomInformation(
            name: 'Winter Aconite Alfanta',
            profileImage: 'assets/images/aconite.jpg',
            post: 'So pretty, Ashy!!',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/aconitepost.jpg',
          ),
          notif.CustomInformation(
            name: 'Ashery Nicole Eleazar',
            profileImage: 'assets/images/ashy.jpg',
            post: 'Parang mabait lang, @Winter Aconite Alfanta',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/nozepost.jpg',
          ),
          notif.CustomInformation(
            name: 'Prince Lomeo Alfanta',
            profileImage: 'assets/images/lomeo.jpg',
            post: 'pobla with mga ropa @Ivan Ruiz @Lance Tyson Ortiz @Heidian Del Mundo',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/lomipost.jpg',
          ),
          notif.CustomInformation(
            name: 'Art Vincent Alfanta',
            profileImage: 'assets/images/art.jpg',
            post: 'Happy anniversary, mahal ko! @Alliana Reese Javier',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/artpost.jpg',
          ),
          notif.CustomInformation(
            name: 'Clane Nathan Alfanta',
            profileImage: 'assets/images/clane.jpg',
            post: '@Vivian Paige Riguella, abs ko o pwet ko?',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/clanepost.jpg',
          ),
          notif.CustomInformation(
            name: 'Crane Ethan Alfanta',
            profileImage: 'assets/images/crane.jpg',
            post: 'Cyle Rigel',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/cranepost.jpg',
          ),
          notif.CustomInformation(
            name: 'Prince Larry Alfanta',
            profileImage: 'assets/images/larry.jpg',
            post: 'Sponty Siargao with my adi',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/larrypost.jpg',
          ),
          notif.CustomInformation(
            name: 'Randell Shan Alfanta',
            profileImage: 'assets/images/randell.jpg',
            post: 'City of Love with my love',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/randellpost.jpg',
          ),
          notif.CustomInformation(
            name: 'Hans Gabriel Alfanta',
            profileImage: 'assets/images/gab.jpg',
            post: 'Bebe tyme habang nasa mga lola ang mga atabs',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/gabpost.jpg',
          ),
          notif.CustomInformation(
            name: 'Winter Aconite Alfanta',
            profileImage: 'assets/images/aconite.jpg',
            post: 'Alexa play Merry Christmas Please Don\'t Call',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/aconitepost.jpg',
          ),
          notif.CustomInformation(
            name: 'Ashery Nicole Eleazar',
            profileImage: 'assets/images/ashy.jpg',
            post: 'Ikakalat ko talagang mahilig ka sa kalbo @Winter Aconite Alfanta',
            description: 'Posted a photo.',
            imageUrl: 'assets/images/nozepost1.jpg',
          ),

          Divider(),
        ],
      ),
    );
  }
}
