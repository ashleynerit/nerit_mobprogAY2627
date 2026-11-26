import 'package:material_ui/material_ui.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Ashley Nicole Nerit',
          profileImage: 'assets/images/ashley.jpg',
          postContent: 'Hi, guys like4like mga ropa ko jan ',
          numOfLikes: 10,
          date: 'November 19',
        ),
        NewsFeedCard(
          userName: 'Prince Lomeo Alfanta',
          profileImage: 'assets/images/lomeo.jpg',
          postContent: 'misyu bbqng maarte',
          numOfLikes: 780,
          postImage: 'assets/images/leticia.jpg',
          date: 'October 11',
        ),
        NewsFeedCard(
          userName: 'Art Vincent Alfanta',
          profileImage: 'assets/images/art.jpg',
          postContent: 'my pretty mowmy',
          numOfLikes: 760,
          postImage: 'assets/images/alliana.jpg',
          date: 'November 24',
        ),
        NewsFeedCard(
          userName: 'Clane Nathan Alfanta',
          profileImage: 'assets/images/clane.jpg',
          postContent: 'vivian',
          numOfLikes: 758,
          postImage: 'assets/images/paige.jpg',
          date: 'May 19',
        ),
        NewsFeedCard(
          userName: 'Crane Ethan Alfanta',
          profileImage: 'assets/images/crane.jpg',
          postContent: 'baby',
          numOfLikes: 726,
          postImage: 'assets/images/euna.jpg',
          date: 'July 28',
        ),
        NewsFeedCard(
          userName: 'Prince Larry Alfanta',
          profileImage: 'assets/images/larry.jpg',
          postContent: 'mi amore',
          numOfLikes: 754,
          postImage: 'assets/images/adi.jpg',
          date: 'March 13',
        ),
        NewsFeedCard(
          userName: 'Randell Shan Alfanta',
          profileImage: 'assets/images/randell.jpg',
          postContent: '6th',
          numOfLikes: 725,
          postImage: 'assets/images/maye.jpg',
          date: 'June 4',
        ),
        NewsFeedCard(
          userName: 'Hans Gabriel Alfanta',
          profileImage: 'assets/images/gab.jpg',
          postContent: 'tulog na',
          numOfLikes: 732,
          postImage: 'assets/images/hya.jpg',
          date: 'December 31',
        ),
        NewsFeedCard(
          userName: 'Winter Aconite Alfanta',
          profileImage: 'assets/images/aconite.jpg',
          postContent: 'So pretty, Ashy!!',
          numOfLikes: 1320,
          postImage: 'assets/images/aconitepost.jpg',
          date: 'December 25',
        ),
        NewsFeedCard(
          userName: 'Ashery Nicole Eleazar',
          profileImage: 'assets/images/ashy.jpg',
          postContent: 'Parang mabait lang, @Winter Aconite Alfanta',
          numOfLikes: 820,
          postImage: 'assets/images/nozepost.jpg',
          date: 'December 25',
        ),
      ],
    );
  }
}
