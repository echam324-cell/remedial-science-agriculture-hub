import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LessonProgress {
  const LessonProgress({
    this.completed = false,
    this.attempts = 0,
    this.bestScore = 0,
    this.bestTotal = 0,
    this.latestScore = 0,
    this.latestTotal = 0,
    this.lastAttemptAt,
  });

  final bool completed;
  final int attempts;
  final int bestScore;
  final int bestTotal;
  final int latestScore;
  final int latestTotal;
  final DateTime? lastAttemptAt;

  double? get bestPercentage =>
      bestTotal == 0 ? null : bestScore / bestTotal;

  factory LessonProgress.fromJson(Map<String, dynamic> json) {
    return LessonProgress(
      completed: json['completed'] == true,
      attempts: (json['attempts'] as num?)?.toInt() ?? 0,
      bestScore: (json['bestScore'] as num?)?.toInt() ?? 0,
      bestTotal: (json['bestTotal'] as num?)?.toInt() ?? 0,
      latestScore: (json['latestScore'] as num?)?.toInt() ?? 0,
      latestTotal: (json['latestTotal'] as num?)?.toInt() ?? 0,
      lastAttemptAt: DateTime.tryParse(json['lastAttemptAt'] as String? ?? ''),
    );
  }

  Map<String, dynamic> toJson() => {
        'completed': completed,
        'attempts': attempts,
        'bestScore': bestScore,
        'bestTotal': bestTotal,
        'latestScore': latestScore,
        'latestTotal': latestTotal,
        'lastAttemptAt': lastAttemptAt?.toIso8601String(),
      };

  LessonProgress copyWith({
    bool? completed,
    int? attempts,
    int? bestScore,
    int? bestTotal,
    int? latestScore,
    int? latestTotal,
    DateTime? lastAttemptAt,
  }) {
    return LessonProgress(
      completed: completed ?? this.completed,
      attempts: attempts ?? this.attempts,
      bestScore: bestScore ?? this.bestScore,
      bestTotal: bestTotal ?? this.bestTotal,
      latestScore: latestScore ?? this.latestScore,
      latestTotal: latestTotal ?? this.latestTotal,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
    );
  }
}

/// Stores small learning-progress records on the device.
///
/// SharedPreferences keeps this feature lightweight and available offline.
/// No account, network request, or remote service is required.
class LearningProgressStore {
  const LearningProgressStore();

  static const String _storageKey = 'learning_progress_v1';

  Future<Map<String, LessonProgress>> loadAll() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(_storageKey);
    if (raw == null || raw.isEmpty) return {};

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return {};
      return decoded.map((title, value) {
        if (value is! Map<String, dynamic>) {
          return MapEntry(title, const LessonProgress());
        }
        return MapEntry(title, LessonProgress.fromJson(value));
      });
    } on FormatException {
      // A damaged progress record should not prevent students opening lessons.
      return {};
    }
  }

  Future<void> recordQuizResult({
    required String lessonTitle,
    required int score,
    required int total,
  }) async {
    if (total <= 0 || score < 0 || score > total) {
      throw ArgumentError('Quiz score must be between zero and the total.');
    }

    final records = await loadAll();
    final previous = records[lessonTitle] ?? const LessonProgress();
    final isFirstAttempt = previous.attempts == 0;
    final isNewBest = isFirstAttempt ||
        score * previous.bestTotal > previous.bestScore * total;

    records[lessonTitle] = previous.copyWith(
      attempts: previous.attempts + 1,
      latestScore: score,
      latestTotal: total,
      bestScore: isNewBest ? score : previous.bestScore,
      bestTotal: isNewBest ? total : previous.bestTotal,
      lastAttemptAt: DateTime.now(),
    );
    await _save(records);
  }

  Future<void> markLessonCompleted(String lessonTitle) async {
    final records = await loadAll();
    final previous = records[lessonTitle] ?? const LessonProgress();
    records[lessonTitle] = previous.copyWith(completed: true);
    await _save(records);
  }

  Future<void> _save(Map<String, LessonProgress> records) async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      records.map((title, progress) => MapEntry(title, progress.toJson())),
    );
    final saved = await preferences.setString(_storageKey, encoded);
    if (!saved) {
      throw StateError('The device could not save learning progress.');
    }
  }
}
