import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:remedial_science_agriculture_hub/services/progress_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('saves quiz attempts, retains the best score and marks completion', () async {
    const store = LearningProgressStore();

    await store.recordQuizResult(
      lessonTitle: 'Photosynthesis',
      score: 3,
      total: 4,
    );
    await store.recordQuizResult(
      lessonTitle: 'Photosynthesis',
      score: 2,
      total: 4,
    );
    await store.markLessonCompleted('Photosynthesis');

    final progress = (await store.loadAll())['Photosynthesis'];

    expect(progress, isNotNull);
    expect(progress!.completed, isTrue);
    expect(progress.attempts, 2);
    expect(progress.bestScore, 3);
    expect(progress.bestTotal, 4);
    expect(progress.latestScore, 2);
    expect(progress.latestTotal, 4);
  });

  test('keeps separate progress records for different lessons', () async {
    const store = LearningProgressStore();

    await store.markLessonCompleted('Microorganisms');
    await store.recordQuizResult(
      lessonTitle: 'Soil and Soil Fertility',
      score: 4,
      total: 4,
    );

    final progress = await store.loadAll();

    expect(progress['Microorganisms']?.completed, isTrue);
    expect(progress['Microorganisms']?.attempts, 0);
    expect(progress['Soil and Soil Fertility']?.bestScore, 4);
  });

  test('rejects an invalid quiz score', () async {
    const store = LearningProgressStore();

    expect(
      () => store.recordQuizResult(
        lessonTitle: 'Photosynthesis',
        score: 5,
        total: 4,
      ),
      throwsArgumentError,
    );
  });
}
