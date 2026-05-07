import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/local_poem_data.dart';
import '../model/poem.dart';

final poetryFeedProvider =
    AsyncNotifierProvider<PoetryFeedNotifier, List<Poem>>(
      PoetryFeedNotifier.new,
    );

class PoetryFeedNotifier extends AsyncNotifier<List<Poem>> {
  @override
  Future<List<Poem>> build() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    return LocalPoemData.poems;
  }

  void toggleLike(String poemId) {
    final poems = state.asData?.value;
    if (poems == null) return;

    state = AsyncData([
      for (final poem in poems)
        if (poem.id == poemId) poem.copyWith(isLiked: !poem.isLiked) else poem,
    ]);
  }
}
