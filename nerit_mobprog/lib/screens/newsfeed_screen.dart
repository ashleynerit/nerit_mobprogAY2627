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
          postContent: 'Hi, magandang buhay!',
          numOfLikes: 1,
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
          numOfLikes: 720,
          postImage: 'assets/images/paige.jpg',
          date: 'May 19',
        ),
      ],
    );
  }
}
