import 'package:assignment/core/constants/app_colors.dart';
import 'package:assignment/providers/feed_provider.dart';
import 'package:assignment/widgets/feed/post_widget.dart';
import 'package:assignment/widgets/feed/shimmer_feed.dart';
import 'package:assignment/widgets/stories/story_tray.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeFeedView extends ConsumerStatefulWidget {
  const HomeFeedView({super.key});

  @override
  ConsumerState<HomeFeedView> createState() => _HomeFeedViewState();
}

class _HomeFeedViewState extends ConsumerState<HomeFeedView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // When we are 2 posts away from bottom (~800px)
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 800) {
      ref.read(feedProvider.notifier).loadMorePosts();
    }
  }

  Future<void> _handleRefresh() async {
    await ref.read(feedProvider.notifier).loadInitialPosts();
  }

  @override
  Widget build(BuildContext context) {
    final feedState = ref.watch(feedProvider);

    return Scaffold(
      appBar: _buildAppBar(context),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            const SliverToBoxAdapter(
              child: StoryTray(),
            ),
            const SliverToBoxAdapter(
              child: Divider(),
            ),
            if (feedState.isLoading)
              const SliverFillRemaining(
                child: ShimmerFeed(),
              )
            else if (feedState.posts.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Text(feedState.error ?? 'No posts available'),
                ),
              )
            else
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (index == feedState.posts.length) {
                      return feedState.isFetchingMore 
                          ? const Padding(
                              padding: EdgeInsets.all(20.0),
                              child: Center(child: CircularProgressIndicator()),
                            )
                          : const SizedBox.shrink();
                    }
                    return PostWidget(post: feedState.posts[index]);
                  },
                  childCount: feedState.posts.length + 1,
                ),
              ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        'Instagram',
        style: GoogleFonts.grandHotel(
          fontSize: 32,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.favorite_border_outlined),
          onPressed: () {
            _showUnimplementedSnackbar(context, 'Notifications');
          },
        ),
        IconButton(
          icon: const Icon(Icons.send_outlined),
          onPressed: () {
            _showUnimplementedSnackbar(context, 'Messages');
          },
        ),
      ],
    );
  }

  void _showUnimplementedSnackbar(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature feature coming soon!'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
