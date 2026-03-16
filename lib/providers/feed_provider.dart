import 'package:assignment/models/post_model.dart';
import 'package:assignment/repositories/post_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// State definition for Pagination
class FeedState {
  final List<PostModel> posts;
  final bool isLoading;
  final bool isFetchingMore;
  final String? error;
  final int currentPage;

  const FeedState({
    required this.posts,
    this.isLoading = false,
    this.isFetchingMore = false,
    this.error,
    this.currentPage = 0,
  });

  FeedState copyWith({
    List<PostModel>? posts,
    bool? isLoading,
    bool? isFetchingMore,
    String? error,
    int? currentPage,
  }) {
    return FeedState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      isFetchingMore: isFetchingMore ?? false, // Clear fetching more by default unless explicitly passing true
      error: error, // Can reset error by passing null or error
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class FeedNotifier extends Notifier<FeedState> {
  late final PostRepository _repository;

  @override
  FeedState build() {
    _repository = ref.watch(postRepositoryProvider);
    // Asynchronously load initial posts
    Future.microtask(() => loadInitialPosts());
    return const FeedState(posts: [], isLoading: true);
  }

  Future<void> loadInitialPosts() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final newPosts = await _repository.fetchPosts(page: 0);
      state = state.copyWith(
        posts: newPosts,
        isLoading: false,
        currentPage: 0,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadMorePosts() async {
    if (state.isLoading || state.isFetchingMore) return; // Prevent multiple calls

    try {
      state = state.copyWith(isFetchingMore: true, error: null);
      final nextPage = state.currentPage + 1;
      final newPosts = await _repository.fetchPosts(page: nextPage);
      
      state = state.copyWith(
        posts: [...state.posts, ...newPosts],
        isFetchingMore: false,
        currentPage: nextPage,
      );
    } catch (e) {
      state = state.copyWith(isFetchingMore: false, error: e.toString());
    }
  }

  void toggleLike(String postId) {
    state = state.copyWith(
      posts: state.posts.map((post) {
        if (post.id == postId) {
          return post.copyWith(
            isLiked: !post.isLiked,
            likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
          );
        }
        return post;
      }).toList(),
    );
  }

  void toggleSave(String postId) {
    state = state.copyWith(
      posts: state.posts.map((post) {
        if (post.id == postId) {
          return post.copyWith(
            isSaved: !post.isSaved,
          );
        }
        return post;
      }).toList(),
    );
  }
}

final feedProvider = NotifierProvider<FeedNotifier, FeedState>(() {
  return FeedNotifier();
});
