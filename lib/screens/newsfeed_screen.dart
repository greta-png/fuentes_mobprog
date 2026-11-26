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
  });

  final String authorName;
  final String avatarAsset;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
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
      date: 'November 26',
      text: 'Nimlai Nimloid, Never!',
      likes: 1000000,
      avatarAsset: 'assets/images/profile_greta.png',
      imageAsset: null,
    ),
    Post(
      authorName: "JonJuanJoshua Richmond",
      date: 'November 20',
      text: 'Kicking off the holiday season!',
      likes: 200,
      avatarAsset: 'assets/images/profile_jon.png',
      imageAsset: 'assets/images/meme.png',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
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
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
