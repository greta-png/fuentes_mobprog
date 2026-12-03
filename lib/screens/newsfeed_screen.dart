import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.avatarAsset,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.isLiked = false,
  });

  final String authorName;
  final String avatarAsset;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  bool isLiked; // true kapag na-like na ng user ang post
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
    final List<Post> _posts = [
    Post(
      authorName: 'Greta Fuentes',
      avatarAsset: 'assets/images/profile_greta.png',
      date: 'November 26',
      text: 'Nimlai Nimloid, Never!',
      likes: 1000000,
      imageAsset: null,
    ),
    Post(
      authorName: 'JonJuanJoshua Richmond',
      avatarAsset: 'assets/images/profile_jon.png',
      date: 'November 20',
      text: 'My marvel heart',
      likes: 200,
      imageAsset: 'assets/images/meme.png',
    ),
    Post(
      authorName: 'Maria Santos',
      avatarAsset: 'assets/images/profile1.png',
      date: 'November 27',
      text: 'Finals week na naman, kape muna tayo.',
      likes: 58,
      imageAsset: null,
    ),
    Post(
      authorName: 'Angela Reyes',
      avatarAsset: 'assets/images/profile2.png',
      date: 'November 28',
      text: 'Weekend vibes. Tulog lang ang kailangan.',
      likes: 143,
      imageAsset: 'assets/images/mememe.png',
    ),
    Post(
      authorName: 'Mark Bautista',
      avatarAsset: 'assets/images/profile3.png',
      date: 'November 29',
      text: 'Nag-debug ako ng 3 oras, missing semicolon lang pala.',
      likes: 320,
      imageAsset: null,
    ),
    Post(
      authorName: 'Kyla Mendoza',
      avatarAsset: 'assets/images/profile4.png',
      date: 'November 30',
      text: 'Walang pasok ngayon, Bonifacio Day!',
      likes: 97,
      imageAsset: 'assets/images/images (2).jpeg',
    ),
    Post(
      authorName: 'JonJuanJoshua Richmond',
      avatarAsset: 'assets/images/profile_jon.png',
      date: 'December 1',
      text: 'May nagangaroling sa labas.',
      likes: 64,
      imageAsset: 'assets/images/nangangaroling.png',
    ),
    Post(
      authorName: 'Bea Villanueva',
      avatarAsset: 'assets/images/profile5.png',
      date: 'December 1',
      text: 'Group project meeting mamaya, huwag kalimutan.',
      likes: 41,
      imageAsset: 'assets/images/images (1).jpeg',
    ),
    Post(
      authorName: 'Carlo Ramos',
      avatarAsset: 'assets/images/profile6.png',
      date: 'December 2',
      text: 'Sino may charger diyan?',
      likes: 12,
      imageAsset: null,
    ),
    Post(
      authorName: 'Jasmine Cruz',
      avatarAsset: 'assets/images/profile7 2.png',
      date: 'December 3',
      text: 'Lab na mamaya, kaya natin to!',
      likes: 205,
      imageAsset: 'assets/images/images.jpeg',
    ),
  ];

  // One like lang bawat user: pindot ulit para i-unlike.
  void _likePost(int index) {
    setState(() {
      final post = _posts[index];
      if (post.isLiked) {
        post.likes -= 1;
        post.isLiked = false;
      } else {
        post.likes += 1;
        post.isLiked = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          avatarAsset: post.avatarAsset,
          date: post.date,
          text: post.text,
          likes: post.likes,
          isLiked: post.isLiked,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}