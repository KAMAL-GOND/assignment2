import 'package:assignment/core/constants/app_colors.dart';
import 'package:assignment/models/user_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PostHeader extends StatelessWidget {
  final UserModel user;

  const PostHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: user.hasStory
                  ? const LinearGradient(
                      colors: AppColors.storyGradientColors,
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    )
                  : null,
            ),
            child: Padding(
              padding: EdgeInsets.all(user.hasStory ? 2.0 : 0.0),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: user.hasStory
                      ? Border.all(color: AppColors.background, width: 1.5)
                      : null,
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: user.profileImageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey[200],
                    ),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              user.username,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () {
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('More options coming soon!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
