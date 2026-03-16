import 'package:assignment/models/post_model.dart';
import 'package:assignment/widgets/feed/post_footer.dart';
import 'package:assignment/widgets/feed/post_header.dart';
import 'package:assignment/widgets/feed/post_media_carousel.dart';
import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  final PostModel post;

  const PostWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostHeader(user: post.user),
        PostMediaCarousel(imageUrls: post.imageUrls),
        PostFooter(post: post),
        const SizedBox(height: 16),
      ],
    );
  }
}
