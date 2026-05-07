import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../provider/poetry_feed_provider.dart';
import '../widgets/feed_error_view.dart';
import '../widgets/feed_header.dart';
import '../widgets/poem_card.dart';
import '../widgets/poetry_loading_view.dart';

class PoetryFeedScreen extends ConsumerWidget {
  const PoetryFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedState = ref.watch(poetryFeedProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: IconButton.filledTonal(
              onPressed: () {},
              icon: const Icon(Icons.auto_stories_rounded),
              tooltip: 'Library',
            ),
          ),
        ],
      ),
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.ink, Color(0xFF11131D), Color(0xFF170F18)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: feedState.when(
            loading: () => const PoetryLoadingView(),
            error: (error, stackTrace) => FeedErrorView(
              message: error.toString(),
              onRetry: () => ref.invalidate(poetryFeedProvider),
            ),
            data: (poems) => CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppConstants.maxContentWidth,
                      ),
                      child: const Padding(
                        padding: EdgeInsets.fromLTRB(20, 18, 20, 12),
                        child: FeedHeader(),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  sliver: SliverList.separated(
                    itemCount: poems.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 18),
                    itemBuilder: (context, index) {
                      final poem = poems[index];
                      return Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: AppConstants.maxContentWidth,
                          ),
                          child: PoemCard(
                            poem: poem,
                            onLikePressed: () => ref
                                .read(poetryFeedProvider.notifier)
                                .toggleLike(poem.id),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
