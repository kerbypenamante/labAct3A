// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Bronny James',
          postContent: 'Kamusta',
          numOfLikes: 67,
          date: 'October 11',
          profileImage: 'assets/fonts/icons/images/bronny.jpg',
        ),
        PostCard(
          userName: 'Kerby Penamante',
          postContent: 'lebron lebron lebron',
          numOfLikes: 999,
          hasImage: true,
          postImage: 'assets/fonts/icons/images/lebron.webp',
          date: 'December 1',
          profileImage: 'assets/fonts/icons/images/lebbb.jpg',
        ),
        PostCard(
          userName: 'jay Pusancho',
          postContent: 'Bakit mo ako niloko ng ganito?',
          numOfLikes: 42,
          date: 'December 1',
          profileImage: 'assets/fonts/icons/images/sad.webp',
        ),
        PostCard(
          userName: 'Julia santos',
          postContent: 'saket ng ginawa mo',
          numOfLikes: 285,
          hasImage: true,
          postImage: 'assets/fonts/icons/images/girl.jpg',
          date: 'December 1',
          profileImage: 'assets/fonts/icons/images/sadgirlpost.webp',
        ),
        PostCard(
          userName: 'Charlie Kirk',
          postContent: 'Working on a new project.',
          numOfLikes: 73,
          date: 'November 30',
          profileImage: 'assets/fonts/icons/images/kirk.webp',
        ),
        PostCard(
          userName: 'Sara DU30',
          postContent: 'Favorite photo of the day.',
          numOfLikes: 510,
          hasImage: true,
          postImage: 'assets/fonts/icons/images/sarapost.webp',
          date: 'November 29',
          profileImage: 'assets/fonts/icons/images/sara.jpg',
        ),
        PostCard(
          userName: 'Bong Bong Marcos',
          postContent: 'Bumili na kayo ng TIMBAAAA!!!!',
          numOfLikes: 88,
          date: 'November 28',
          profileImage: 'assets/fonts/icons/images/bbm.jpg',
        ),
        PostCard(
          userName: 'Tatay Digong',
          postContent: 'Another great memory!',
          numOfLikes: 326,
          hasImage: true,
          postImage: 'assets/fonts/icons/images/digongpost.jpg',
          date: 'November 27',
          profileImage: 'assets/fonts/icons/images/digongprof.jpg',
        ),
        PostCard(
          userName: 'Mimiyuhhhh',
          postContent: 'Enjoying the weekend.',
          numOfLikes: 105,
          date: 'November 26',
          profileImage: 'assets/fonts/icons/images/oppa.jpg',
        ),
        PostCard(
          userName: 'Kerwin noja',
          postContent: 'Keep creating and sharing.',
          numOfLikes: 412,
          hasImage: true,
          postImage: 'assets/fonts/icons/images/th.webp',
          date: 'November 25',
          profileImage: 'assets/fonts/icons/images/kerwin.webp',
        ),
      ],
    );
  }
}
