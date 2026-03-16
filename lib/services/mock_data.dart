import 'package:assignment/models/post_model.dart';
import 'package:assignment/models/user_model.dart';
import 'package:uuid/uuid.dart';
import 'dart:math';

class MockDataService {
  static const List<String> _profileImages = [
    'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1527980965255-d3b416303d12?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
  ];

  static const List<String> _postImages = [
    // Vertical images for good looking feed
    'https://images.unsplash.com/photo-1682687220199-d0124f48f95b?auto=format&fit=crop&w=600&h=800&q=80',
    'https://images.unsplash.com/photo-1707343843437-caacff5cfa74?auto=format&fit=crop&w=600&h=800&q=80',
    'https://images.unsplash.com/photo-1682687982501-1e58f813f228?auto=format&fit=crop&w=600&h=800&q=80',
    'https://images.unsplash.com/photo-1705861144337-332306352cb2?auto=format&fit=crop&w=600&h=800&q=80',
    'https://images.unsplash.com/photo-1682687220063-4742bd7fd538?auto=format&fit=crop&w=600&h=800&q=80',
    'https://images.unsplash.com/photo-1707343848552-893e05dba6ac?auto=format&fit=crop&w=600&h=800&q=80',
    // Square images
    'https://images.unsplash.com/photo-1682695796954-bad0d0f59ff1?auto=format&fit=crop&w=800&h=800&q=80',
    'https://images.unsplash.com/photo-1682685797769-481b48222adf?auto=format&fit=crop&w=800&h=800&q=80',
    // Landscape images
    'https://images.unsplash.com/photo-1682687221038-404cb8830901?auto=format&fit=crop&w=800&h=500&q=80',
  ];

  static const List<String> _usernames = [
    'kamal.dev',
    'flutter.dev',
    'dart_vader',
    'ui_master',
    'pixel_perfect',
    'zrex_official',
    'jane_doe',
    'john_smith'
  ];

  static const List<String> _captions = [
    'Just another beautiful day! ☀️ #vibes',
    'Learning Flutter Riverpod and deeply loving it. 💙 #flutter #coding',
    'Exploring new places. 🏔️',
    'Coffee and code. ☕💻',
    'Pixel perfect UI takes time, but it is worth it! 🚀 ✨',
    'The "Mirror" Test is real. Challenge accepted. 😎',
    'Life is beautiful. Capture the moments. 📸',
  ];

  static final Random _random = Random(42);

  static Future<List<PostModel>> generateMockPosts(int count, {int page = 0}) async {
    // Artificial delay to simulate network latency
    await Future.delayed(const Duration(milliseconds: 1500));

    return List.generate(count, (index) {
      final userIndex = _random.nextInt(_usernames.length);
      final hasMultipleImages = _random.nextDouble() > 0.7; // 30% chance for carousel
      
      List<String> images = [];
      if (hasMultipleImages) {
        int numImages = 2 + _random.nextInt(3); // 2 to 4 images
        for (int i = 0; i < numImages; i++) {
          images.add(_postImages[_random.nextInt(_postImages.length)]);
        }
      } else {
        images.add(_postImages[_random.nextInt(_postImages.length)]);
      }

      final createdMinutesAgo = _random.nextInt(60 * 24 * 3); // Up to 3 days ago

      return PostModel(
        id: const Uuid().v4(),
        user: UserModel(
          id: const Uuid().v4(),
          username: _usernames[userIndex],
          profileImageUrl: _profileImages[userIndex],
          hasStory: _random.nextBool(),
        ),
        imageUrls: images,
        caption: _captions[_random.nextInt(_captions.length)],
        likesCount: _random.nextInt(10000),
        commentsCount: _random.nextInt(500),
        createdAt: DateTime.now().subtract(Duration(minutes: createdMinutesAgo)),
        isLiked: false,
        isSaved: false,
      );
    });
  }

  static Future<List<UserModel>> getMockStories() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.generate(8, (index) {
      return UserModel(
        id: const Uuid().v4(),
        username: _usernames[index % _usernames.length],
        profileImageUrl: _profileImages[index % _profileImages.length],
        hasStory: true, // They are in stories tray, so they have one
      );
    });
  }
}
