import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Service for managing action jobs
/// Implements Core Rule #1: No Silent Deletes - All destructive actions route through action_jobs
class ActionJobsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Job statuses
  static const String statusPending = 'pending';
  static const String statusProcessing = 'processing';
  static const String statusCompleted = 'completed';
  static const String statusFailed = 'failed';
  static const String statusCancelled = 'cancelled';

  /// Job types
  static const String typeDeleteAsset = 'delete_asset';
  static const String typeDeleteSession = 'delete_session';
  static const String typeMoveToTrash = 'move_to_trash';
  static const String typePermanentDelete = 'permanent_delete';

  /// Create a new action job
  /// All destructive actions must go through this method
  Future<String?> createActionJob({
    required String type,
    required String targetId,
    required Map<String, dynamic> metadata,
    String? targetCollection,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('Cannot create action job: User not authenticated');
        return null;
      }

      final jobRef = _firestore.collection('action_jobs').doc();
      
      await jobRef.set({
        'userId': user.uid,
        'type': type,
        'targetId': targetId,
        'targetCollection': targetCollection,
        'status': statusPending,
        'metadata': metadata,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Action job created: ${jobRef.id}');
      return jobRef.id;
    } catch (e) {
      debugPrint('Error creating action job: $e');
      return null;
    }
  }

  /// Queue a delete action (moves to trash first)
  Future<String?> queueDeleteAction({
    required String targetId,
    required String collection,
    Map<String, dynamic>? metadata,
  }) async {
    return createActionJob(
      type: typeMoveToTrash,
      targetId: targetId,
      targetCollection: collection,
      metadata: {
        ...?metadata,
        'action': 'delete',
        'originalCollection': collection,
      },
    );
  }

  /// Queue a permanent delete action
  Future<String?> queuePermanentDelete({
    required String targetId,
    required String collection,
    Map<String, dynamic>? metadata,
  }) async {
    return createActionJob(
      type: typePermanentDelete,
      targetId: targetId,
      targetCollection: collection,
      metadata: {
        ...?metadata,
        'action': 'permanent_delete',
        'originalCollection': collection,
      },
    );
  }

  /// Get action job by ID
  Future<Map<String, dynamic>?> getActionJob(String jobId) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final jobDoc = await _firestore
          .collection('action_jobs')
          .doc(jobId)
          .get();

      if (!jobDoc.exists) return null;
      if (jobDoc.data()?['userId'] != user.uid) return null;

      return {
        'id': jobDoc.id,
        ...jobDoc.data()!,
      };
    } catch (e) {
      debugPrint('Error getting action job: $e');
      return null;
    }
  }

  /// Get all pending action jobs for current user
  Stream<List<Map<String, dynamic>>> watchPendingJobs() {
    final user = _auth.currentUser;
    if (user == null) {
      return Stream.value([]);
    }

    return _firestore
        .collection('action_jobs')
        .where('userId', isEqualTo: user.uid)
        .where('status', isEqualTo: statusPending)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => {
                  'id': doc.id,
                  ...doc.data(),
                })
            .toList());
  }

  /// Cancel an action job
  Future<bool> cancelJob(String jobId) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      final jobDoc = await _firestore
          .collection('action_jobs')
          .doc(jobId)
          .get();

      if (!jobDoc.exists) return false;
      if (jobDoc.data()?['userId'] != user.uid) return false;
      if (jobDoc.data()?['status'] != statusPending) return false;

      await _firestore.collection('action_jobs').doc(jobId).update({
        'status': statusCancelled,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return true;
    } catch (e) {
      debugPrint('Error cancelling job: $e');
      return false;
    }
  }
}

