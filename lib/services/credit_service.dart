import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Service for managing user credits
/// Implements Core Rule #4: Credit Ledger
class CreditService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Check if user has sufficient credits before running AI command
  /// Returns true if user has enough credits, false otherwise
  Future<bool> checkCredits(int requiredCredits) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('Credit check failed: User not authenticated');
        return false;
      }

      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      
      if (!userDoc.exists) {
        debugPrint('Credit check failed: User document does not exist');
        return false;
      }

      final credits = userDoc.data()?['credits'] as int? ?? 0;
      final hasEnough = credits >= requiredCredits;

      if (!hasEnough) {
        debugPrint('Insufficient credits: $credits available, $requiredCredits required');
      }

      return hasEnough;
    } catch (e) {
      debugPrint('Error checking credits: $e');
      return false;
    }
  }

  /// Get current credit balance
  Future<int> getCreditBalance() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return 0;

      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      
      if (!userDoc.exists) return 0;

      return userDoc.data()?['credits'] as int? ?? 0;
    } catch (e) {
      debugPrint('Error getting credit balance: $e');
      return 0;
    }
  }

  /// Deduct credits (should be called by Cloud Function after AI command)
  /// This is a client-side helper - actual deduction should happen server-side
  Future<bool> deductCredits(int amount) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Check if user has enough credits
      final hasEnough = await checkCredits(amount);
      if (!hasEnough) return false;

      // Note: In production, this should be done via Cloud Function
      // to prevent client-side manipulation
      await _firestore.collection('users').doc(user.uid).update({
        'credits': FieldValue.increment(-amount),
        'lastCreditUpdate': FieldValue.serverTimestamp(),
      });

      return true;
    } catch (e) {
      debugPrint('Error deducting credits: $e');
      return false;
    }
  }

  /// Listen to credit balance changes
  Stream<int> watchCredits() {
    final user = _auth.currentUser;
    if (user == null) {
      return Stream.value(0);
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .snapshots()
        .map((doc) => doc.data()?['credits'] as int? ?? 0);
  }

  /// Initialize user document with default credits (call after registration)
  Future<void> initializeUserCredits({int initialCredits = 10}) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return;

      final userRef = _firestore.collection('users').doc(user.uid);
      final userDoc = await userRef.get();

      if (!userDoc.exists) {
        await userRef.set({
          'credits': initialCredits,
          'createdAt': FieldValue.serverTimestamp(),
          'lastCreditUpdate': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      debugPrint('Error initializing user credits: $e');
    }
  }
}

