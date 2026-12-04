import 'dart:async';

import 'package:soundsight/screens/composition/models/published_composition.dart';
import 'package:soundsight/screens/composition/services/published_composition_service.dart';
import 'package:soundsight/screens/composition/services/published_composition_play_service.dart';

class PublishedCompositionFeed {
  PublishedCompositionFeed(
    List<PublishedComposition> compositions,
    Map<String, int> playCounts,
  ) : compositions = List.unmodifiable(compositions),
      _playCounts = Map.unmodifiable(playCounts);

  final List<PublishedComposition> compositions;
  final Map<String, int> _playCounts;

  int playsFor(PublishedComposition composition) =>
      _playCounts[composition.id] ?? 0;
}

class PublishedCompositionFeedService {
  final PublishedCompositionService compositionService =
      PublishedCompositionService();
  final PublishedCompositionPlayService playService =
      PublishedCompositionPlayService();

  Stream<PublishedCompositionFeed> watch() {
    late final StreamController<PublishedCompositionFeed> controller;
    StreamSubscription<List<PublishedComposition>>? compositionsSubscription;
    final playSubscriptions = <String, StreamSubscription<int>>{};
    final playCounts = <String, int>{};
    final readyPostIds = <String>{};
    var compositions = <PublishedComposition>[];
    var cancelled = false;

    void emitFeed() {
      if (cancelled ||
          !readyPostIds.containsAll(
            compositions.map((composition) => composition.id),
          )) {
        return;
      }
      controller.add(PublishedCompositionFeed(compositions, playCounts));
    }

    void reportError(Object error, StackTrace stackTrace) {
      if (!cancelled) controller.addError(error, stackTrace);
    }

    controller = StreamController<PublishedCompositionFeed>(
      onListen: () {
        compositionsSubscription = compositionService
            .getPublishedCompositions()
            .listen((updatedCompositions) {
              if (cancelled) return;
              compositions = updatedCompositions;
              final activePostIds = compositions
                  .map((composition) => composition.id)
                  .toSet();

              for (final postId in playSubscriptions.keys.toList()) {
                if (activePostIds.contains(postId)) continue;
                unawaited(playSubscriptions.remove(postId)!.cancel());
                playCounts.remove(postId);
                readyPostIds.remove(postId);
              }

              for (final composition in compositions) {
                final postId = composition.id;
                if (playSubscriptions.containsKey(postId)) continue;
                playSubscriptions[postId] = playService
                    .getPlayCount(composition)
                    .listen((count) {
                      if (cancelled || !playSubscriptions.containsKey(postId)) {
                        return;
                      }
                      playCounts[postId] = count;
                      readyPostIds.add(postId);
                      emitFeed();
                    }, onError: reportError);
              }

              emitFeed();
            }, onError: reportError);
      },
      onCancel: () async {
        cancelled = true;
        await compositionsSubscription?.cancel();
        await Future.wait(
          playSubscriptions.values.map((subscription) => subscription.cancel()),
        );
        playSubscriptions.clear();
      },
    );

    return controller.stream;
  }
}
