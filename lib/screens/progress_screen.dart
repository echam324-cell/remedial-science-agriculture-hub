import 'package:flutter/material.dart';

import '../data/lesson_content.dart';
import '../models/lesson_model.dart';
import '../services/progress_store.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({
    super.key,
    this.store = const LearningProgressStore(),
  });

  final LearningProgressStore store;

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  late Future<Map<String, LessonProgress>> _progressFuture;

  @override
  void initState() {
    super.initState();
    _progressFuture = widget.store.loadAll();
  }

  void _refresh() {
    setState(() {
      _progressFuture = widget.store.loadAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My learning progress'),
        actions: [
          IconButton(
            tooltip: 'Refresh progress',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: FutureBuilder<Map<String, LessonProgress>>(
        future: _progressFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Progress could not be loaded. Please try again.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final progress = snapshot.data ?? {};
          final lessons = learningLessons.values.toList();
          final completed = lessons
              .where((lesson) => progress[lesson.title]?.completed ?? false)
              .length;
          final completion = lessons.isEmpty ? 0.0 : completed / lessons.length;
          final attempts = progress.values.fold<int>(
            0,
            (sum, item) => sum + item.attempts,
          );

          return ListView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF145B45), Color(0xFF247A59)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'YOUR LEARNING JOURNEY',
                      style: TextStyle(
                        color: Color(0xFFFFD987),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$completed of ${lessons.length} lessons completed',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: completion,
                        minHeight: 9,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFFFD987),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$attempts quiz attempts recorded on this device',
                      style: const TextStyle(color: Colors.white, height: 1.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Progress by subject',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF17372D),
                ),
              ),
              const SizedBox(height: 12),
              for (final subject in ['Science', 'Agriculture'])
                _SubjectProgressCard(
                  subject: subject,
                  lessons: lessons
                      .where((lesson) => lesson.subject == subject)
                      .toList(),
                  progress: progress,
                ),
              const SizedBox(height: 12),
              const Text(
                'Your progress is saved on this phone. You can view it without an internet connection.',
                style: TextStyle(color: Color(0xFF53645A), height: 1.45),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SubjectProgressCard extends StatelessWidget {
  const _SubjectProgressCard({
    required this.subject,
    required this.lessons,
    required this.progress,
  });

  final String subject;
  final List<LearningLesson> lessons;
  final Map<String, LessonProgress> progress;

  @override
  Widget build(BuildContext context) {
    final completed = lessons
        .where((lesson) => progress[lesson.title]?.completed ?? false)
        .length;
    final fraction = lessons.isEmpty ? 0.0 : completed / lessons.length;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    subject,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Text(
                  '$completed/${lessons.length} completed',
                  style: const TextStyle(
                    color: Color(0xFF53645A),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 7,
                backgroundColor: const Color(0xFFE8ECE7),
                color: const Color(0xFF39845B),
              ),
            ),
            const SizedBox(height: 10),
            for (final lesson in lessons)
              _LessonProgressRow(
                lesson: lesson,
                progress: progress[lesson.title] ?? const LessonProgress(),
              ),
          ],
        ),
      ),
    );
  }
}

class _LessonProgressRow extends StatelessWidget {
  const _LessonProgressRow({
    required this.lesson,
    required this.progress,
  });

  final LearningLesson lesson;
  final LessonProgress progress;

  @override
  Widget build(BuildContext context) {
    final status = progress.completed ? 'Completed' : 'Not completed';
    final scoreText = progress.attempts == 0
        ? 'Quiz not attempted yet'
        : 'Best quiz score: ${progress.bestScore}/${progress.bestTotal} · ${progress.attempts} attempt(s)';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            progress.completed
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: progress.completed
                ? const Color(0xFF39845B)
                : const Color(0xFF89948D),
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  '$status · $scoreText',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
