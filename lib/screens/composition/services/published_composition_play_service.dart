import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:soundsight/screens/composition/models/published_composition.dart';

class PublishedCompositionPlayService {
  final FirebaseFirestore database = FirebaseFirestore.instance;

  Stream<int> getPlayCount(PublishedComposition composition) {
    return database
        .collection('compositionPlays')
        .where('postId', isEqualTo: composition.id)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .where((document) => document.data()['userId'] != composition.ownerId)
            .length);
  }

  Future<void> recordPlay(PublishedComposition composition) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.uid == composition.ownerId) return;

    final postId = composition.id;

    final playReference = database
        .collection('compositionPlays')
        .doc('${postId}_${user.uid}');

    try {
      await database.runTransaction<void>((transaction) async {
        final playDocument = await transaction.get(playReference);
        if (playDocument.exists) return;

        transaction.set(playReference, {
          'postId': postId,
          'userId': user.uid,
        });
      });
    } catch (error) {
      // Tracking must not interrupt audio; another play can retry the write.
      debugPrint('Published composition play tracking failed: $error');
    }
  }
}
