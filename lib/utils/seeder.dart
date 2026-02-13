import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class DatabaseSeeder {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> seedInitialData() async {
    final user = _auth.currentUser;
    if (user == null) {
      debugPrint('❌ Seeding Failed: No user logged in.');
      return;
    }

    try {
      // 1. Seed User & Credits (Bypassing rules requires Admin SDK,
      // but for local dev we assume we are fixing rules or using a function.
      // For now, we manually create the doc structure so the app doesn't crash).
      await _db.collection('users').doc(user.uid).set({
        'plan': 'pro_monthly',
        'createdAt': FieldValue.serverTimestamp(),
        'lastCreditUpdate': FieldValue.serverTimestamp(),
        'credits': 500,
        'settings': {
          'vaultEnabled': true,
          'scanBatchSize': 500,
        },
      }, SetOptions(merge: true));

      // 2. Seed a Fake Scan Session (see FIRESTORE_SCHEMA.md)
      final sessionRef = _db.collection('scan_sessions').doc();
      await sessionRef.set({
        'userId': user.uid,
        'status': 'completed',
        'startedAt': FieldValue.serverTimestamp(),
        'summary': {
          'junkCount': 5,
          'bytesSaved': 15000000, // 15 MB
          'cloudCostSaved': 0.45, // 45 cents
        },
      });

      // 3. Seed 5 Fake Assets (Junk) — 256px thumbnails only (Rule #2)
      final List<String> reasons = ['screenshot', 'blurry', 'duplicate'];
      for (int i = 0; i < 5; i++) {
        await _db.collection('assets').add({
          'userId': user.uid,
          'sessionId': sessionRef.id,
          'localAssetId': 'mock_asset_$i',
          'thumbHash': 'mock_hash_$i',
          'metadata': {
            'bytesEstimated': 3000000,
            'isScreenshot': i % 2 == 0,
          },
          'labels': {
            'primary': 'junk',
            'reason': reasons[i % 3],
            'confidence': 0.95,
          },
          'reviewDecision': 'pending',
        });
      }

      // 4. Seed a Pending Action Job (Rule #1: No Silent Deletes)
      await _db.collection('action_jobs').add({
        'userId': user.uid,
        'type': 'delete_asset',
        'targetId': 'mock_asset_0',
        'targetCollection': 'assets',
        'status': 'pending',
        'metadata': {
          'reason': 'User requested deletion',
        },
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      debugPrint('✅ Seeding Complete! Check your Firestore Console.');
    } catch (e) {
      debugPrint('❌ Seeding Error: $e');
    }
  }
}

