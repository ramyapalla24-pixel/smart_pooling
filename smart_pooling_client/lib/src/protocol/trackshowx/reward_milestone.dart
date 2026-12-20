/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RewardMilestone
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardMilestone._({
    required this.badgeKey,
    required this.title,
    required this.description,
    required this.category,
    required this.points,
    required this.currentProgress,
    required this.targetProgress,
    required this.isUnlocked,
  });

  factory RewardMilestone({
    required String badgeKey,
    required String title,
    required String description,
    required String category,
    required int points,
    required int currentProgress,
    required int targetProgress,
    required bool isUnlocked,
  }) = _RewardMilestoneImpl;

  factory RewardMilestone.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardMilestone(
      badgeKey: jsonSerialization['badgeKey'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      points: jsonSerialization['points'] as int,
      currentProgress: jsonSerialization['currentProgress'] as int,
      targetProgress: jsonSerialization['targetProgress'] as int,
      isUnlocked: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isUnlocked'],
      ),
    );
  }

  String badgeKey;

  String title;

  String description;

  String category;

  int points;

  int currentProgress;

  int targetProgress;

  bool isUnlocked;

  /// Returns a shallow copy of this [RewardMilestone]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardMilestone copyWith({
    String? badgeKey,
    String? title,
    String? description,
    String? category,
    int? points,
    int? currentProgress,
    int? targetProgress,
    bool? isUnlocked,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardMilestone',
      'badgeKey': badgeKey,
      'title': title,
      'description': description,
      'category': category,
      'points': points,
      'currentProgress': currentProgress,
      'targetProgress': targetProgress,
      'isUnlocked': isUnlocked,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardMilestone',
      'badgeKey': badgeKey,
      'title': title,
      'description': description,
      'category': category,
      'points': points,
      'currentProgress': currentProgress,
      'targetProgress': targetProgress,
      'isUnlocked': isUnlocked,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RewardMilestoneImpl extends RewardMilestone {
  _RewardMilestoneImpl({
    required String badgeKey,
    required String title,
    required String description,
    required String category,
    required int points,
    required int currentProgress,
    required int targetProgress,
    required bool isUnlocked,
  }) : super._(
         badgeKey: badgeKey,
         title: title,
         description: description,
         category: category,
         points: points,
         currentProgress: currentProgress,
         targetProgress: targetProgress,
         isUnlocked: isUnlocked,
       );

  /// Returns a shallow copy of this [RewardMilestone]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardMilestone copyWith({
    String? badgeKey,
    String? title,
    String? description,
    String? category,
    int? points,
    int? currentProgress,
    int? targetProgress,
    bool? isUnlocked,
  }) {
    return RewardMilestone(
      badgeKey: badgeKey ?? this.badgeKey,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      points: points ?? this.points,
      currentProgress: currentProgress ?? this.currentProgress,
      targetProgress: targetProgress ?? this.targetProgress,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }
}
