import 'package:flutter_test/flutter_test.dart';
import 'package:remedial_science_agriculture_hub/data/lesson_content.dart';
import 'package:remedial_science_agriculture_hub/data/sample_content.dart';

void main() {
  group('Grade 7 lesson catalogue', () {
    test('every Grade 7 topic opens a matching bundled lesson', () {
      var topicCount = 0;

      for (final subject in learningSubjects) {
        for (final topic in subject.topics.where((item) => item.grade == 7)) {
          topicCount++;
          final lesson = learningLessons[topic.title];

          expect(lesson, isNotNull, reason: '${topic.title} must have offline lesson content');
          expect(lesson!.grade, 7, reason: '${topic.title} must be tagged Grade 7');
          expect(lesson.subject, subject.title, reason: '${topic.title} must appear under the correct subject');
        }
      }

      expect(topicCount, 14, reason: 'The current Grade 7 catalogue contains fourteen lessons');
    });

    test('each Grade 7 lesson has teaching notes and a usable quiz', () {
      final grade7Lessons = learningLessons.values.where((lesson) => lesson.grade == 7);

      expect(grade7Lessons.length, 14);

      for (final lesson in grade7Lessons) {
        expect(lesson.objectives, isNotEmpty, reason: lesson.title);
        expect(lesson.keyTerms, isNotEmpty, reason: lesson.title);
        expect(lesson.sections.length, greaterThanOrEqualTo(3), reason: lesson.title);
        expect(lesson.activity, isNotEmpty, reason: lesson.title);
        expect(lesson.homework, isNotEmpty, reason: lesson.title);
        expect(lesson.questions.length, greaterThanOrEqualTo(4), reason: lesson.title);

        for (final question in lesson.questions) {
          expect(question.options.length, greaterThanOrEqualTo(2), reason: lesson.title);
          expect(question.correctIndex, inInclusiveRange(0, question.options.length - 1), reason: lesson.title);
        }
      }
    });
  });
}
