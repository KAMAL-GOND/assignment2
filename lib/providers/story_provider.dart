import 'package:assignment/models/user_model.dart';
import 'package:assignment/services/mock_data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final storyProvider = FutureProvider<List<UserModel>>((ref) async {
  return await MockDataService.getMockStories();
});
