import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Ashley Nicole Nerit',
          profileImageUrl: 'assets/images/ashley.jpg',
          postContent: 'Hi, guys like4like mga ropa ko jan ',
          numOfLikes: 10,
          date: 'November 19',
        ),
        PostCard(
          userName: 'Prince Lomeo Alfanta',
          profileImageUrl: 'assets/images/lomeo.jpg',
          postContent: 'misyu bbqng maarte',
          numOfLikes: 780,
          imageUrl: 'assets/images/leticia.jpg',
          date: 'October 11',
        ),
        PostCard(
          userName: 'Art Vincent Alfanta',
          profileImageUrl: 'assets/images/art.jpg',
          postContent: 'my pretty mowmy',
          numOfLikes: 760,
          imageUrl: 'assets/images/alliana.jpg',
          date: 'November 24',
        ),
        PostCard(
          userName: 'Clane Nathan Alfanta',
          profileImageUrl: 'assets/images/clane.jpg',
          postContent: 'vivian',
          numOfLikes: 758,
          imageUrl: 'assets/images/paige.jpg',
          date: 'May 19',
        ),
        PostCard(
          userName: 'Crane Ethan Alfanta',
          profileImageUrl: 'assets/images/crane.jpg',
          postContent: 'baby',
          numOfLikes: 726,
          imageUrl: 'assets/images/euna.jpg',
          date: 'July 28',
        ),
        PostCard(
          userName: 'Prince Larry Alfanta',
          profileImageUrl: 'assets/images/larry.jpg',
          postContent: 'mi amore',
          numOfLikes: 754,
          imageUrl: 'assets/images/adi.jpg',
          date: 'March 13',
        ),
        PostCard(
          userName: 'Randell Shan Alfanta',
          profileImageUrl: 'assets/images/randell.jpg',
          postContent: '6th',
          numOfLikes: 725,
          imageUrl: 'assets/images/maye.jpg',
          date: 'June 4',
        ),
        PostCard(
          userName: 'Hans Gabriel Alfanta',
          profileImageUrl: 'assets/images/gab.jpg',
          postContent: 'tulog na',
          numOfLikes: 732,
          imageUrl: 'assets/images/hya.jpg',
          date: 'December 31',
        ),
        PostCard(
          userName: 'Winter Aconite Alfanta',
          profileImageUrl: 'assets/images/aconite.jpg',
          postContent: 'So pretty, Ashy!!',
          numOfLikes: 1320,
          imageUrl: 'assets/images/aconitepost.jpg',
          date: 'December 25',
        ),
        PostCard(
          userName: 'Ashery Nicole Eleazar',
          profileImageUrl: 'assets/images/ashy.jpg',
          postContent: 'Parang mabait lang, @Winter Aconite Alfanta',
          numOfLikes: 820,
          imageUrl: 'assets/images/nozepost.jpg',
          date: 'December 25',
        ),
      ],
    );
  }
}
