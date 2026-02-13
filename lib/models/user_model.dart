import 'package:cloud_firestore/cloud_firestore.dart';

/// User model for Firestore
class UserModel {
  final String uid;
  final int credits;
  final DateTime? createdAt;
  final DateTime? lastCreditUpdate;
  final Map<String, dynamic>? metadata;

  UserModel({
    required this.uid,
    required this.credits,
    this.createdAt,
    this.lastCreditUpdate,
    this.metadata,
  });

  /// Create from Firestore document
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      credits: data['credits'] as int? ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      lastCreditUpdate: (data['lastCreditUpdate'] as Timestamp?)?.toDate(),
      metadata: data['metadata'] as Map<String, dynamic>?,
    );
  }

  /// Convert to Firestore map
  Map<String, dynamic> toFirestore() {
    return {
      'credits': credits,
      if (createdAt != null) 'createdAt': Timestamp.fromDate(createdAt!),
      if (lastCreditUpdate != null)
        'lastCreditUpdate': Timestamp.fromDate(lastCreditUpdate!),
      if (metadata != null) 'metadata': metadata,
    };
  }

  /// Copy with method
  UserModel copyWith({
    String? uid,
    int? credits,
    DateTime? createdAt,
    DateTime? lastCreditUpdate,
    Map<String, dynamic>? metadata,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      credits: credits ?? this.credits,
      createdAt: createdAt ?? this.createdAt,
      lastCreditUpdate: lastCreditUpdate ?? this.lastCreditUpdate,
      metadata: metadata ?? this.metadata,
    );
  }
}

