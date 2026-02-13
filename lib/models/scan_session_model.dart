import 'package:cloud_firestore/cloud_firestore.dart';

/// Scan session model for Firestore (see FIRESTORE_SCHEMA.md).
class ScanSessionModel {
  final String id;
  final String userId;
  final String status;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final ScanSessionSummary? summary;
  final Map<String, dynamic>? metadata;

  ScanSessionModel({
    required this.id,
    required this.userId,
    required this.status,
    this.startedAt,
    this.endedAt,
    this.summary,
    this.metadata,
  });

  factory ScanSessionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return ScanSessionModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      status: data['status'] as String? ?? 'pending',
      startedAt: (data['startedAt'] as Timestamp?)?.toDate(),
      endedAt: (data['endedAt'] as Timestamp?)?.toDate(),
      summary: data['summary'] != null
          ? ScanSessionSummary.fromMap(
              data['summary'] as Map<String, dynamic>,
            )
          : null,
      metadata: data['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'status': status,
      if (startedAt != null) 'startedAt': Timestamp.fromDate(startedAt!),
      if (endedAt != null) 'endedAt': Timestamp.fromDate(endedAt!),
      if (summary != null) 'summary': summary!.toMap(),
      if (metadata != null) 'metadata': metadata,
    };
  }

  ScanSessionModel copyWith({
    String? id,
    String? userId,
    String? status,
    DateTime? startedAt,
    DateTime? endedAt,
    ScanSessionSummary? summary,
    Map<String, dynamic>? metadata,
  }) {
    return ScanSessionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      summary: summary ?? this.summary,
      metadata: metadata ?? this.metadata,
    );
  }
}

class ScanSessionSummary {
  final int junkCount;
  final int bytesSaved;
  final double cloudCostSaved;

  ScanSessionSummary({
    this.junkCount = 0,
    this.bytesSaved = 0,
    this.cloudCostSaved = 0,
  });

  factory ScanSessionSummary.fromMap(Map<String, dynamic> m) {
    return ScanSessionSummary(
      junkCount: (m['junkCount'] as num?)?.toInt() ?? 0,
      bytesSaved: (m['bytesSaved'] as num?)?.toInt() ?? 0,
      cloudCostSaved: (m['cloudCostSaved'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'junkCount': junkCount,
      'bytesSaved': bytesSaved,
      'cloudCostSaved': cloudCostSaved,
    };
  }
}
