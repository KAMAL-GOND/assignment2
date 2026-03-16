import 'package:assignment/core/constants/app_colors.dart';
import 'package:assignment/models/post_model.dart';
import 'package:assignment/providers/feed_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timeago/timeago.dart' as timeago;

class PostFooter extends ConsumerWidget {
  final PostModel post;

  const PostFooter({super.key, required this.post});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Action Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
          child: Row(
            children: [
              _buildIconButton(
                icon: post.isLiked ? Icons.favorite : Icons.favorite_border,
                color: post.isLiked ? Colors.red : AppColors.textPrimary,
                onPressed: () {
                  ref.read(feedProvider.notifier).toggleLike(post.id);
                },
              ),
              const SizedBox(width: 16),
              _buildIconButton(
                icon: Icons.chat_bubble_outline,
                onPressed: () => _showSnackbar(context, 'Comments'),
              ),
              const SizedBox(width: 16),
              _buildIconButton(
                icon: Icons.send_outlined,
                onPressed: () => _showSnackbar(context, 'Share'),
              ),
              const Spacer(),
              _buildIconButton(
                icon: post.isSaved ? Icons.bookmark : Icons.bookmark_border,
                onPressed: () {
                  ref.read(feedProvider.notifier).toggleSave(post.id);
                },
              ),
            ],
          ),
        ),
        
        // Likes
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            '${_formatNumber(post.likesCount)} likes',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ),
        
        // Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 13),
              children: [
                TextSpan(
                  text: '${post.user.username} ',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(text: post.caption),
              ],
            ),
          ),
        ),

        // Comments count
        if (post.commentsCount > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2.0),
            child: GestureDetector(
              onTap: () => _showSnackbar(context, 'Comments'),
              child: Text(
                'View all ${post.commentsCount} comments',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ),
          ),
          
        // Timestamp
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2.0),
          child: Text(
            timeago.format(post.createdAt, locale: 'en_short'),
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    Color color = AppColors.textPrimary,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Icon(
        icon,
        color: color,
        size: 26,
      ),
    );
  }

  void _showSnackbar(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature feature coming soon!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _formatNumber(int number) {
    if (number > 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number > 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}
