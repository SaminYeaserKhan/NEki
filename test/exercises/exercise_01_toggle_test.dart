// Exercise 1: write DailyPrayerRecord.toggle yourself.
// Instructions: exercises/01-toggle.md
//
// Run only these tests with:
//   flutter test test/exercises/exercise_01_toggle_test.dart
//
// Each test checks one rule from the exercise. When a test fails, read its
// name and the "Expected / Actual" lines first: they tell you which rule
// your code breaks.

import 'package:flutter_test/flutter_test.dart';
import 'package:neki/features/namaz/models/prayer_tracker_model.dart';

void main() {
  const empty = DailyPrayerRecord(dateKey: '2026-12-18');

  group('Exercise 1: toggle', () {
    test('Rule 1: toggling a prayer that is off turns it on', () {
      final record = empty.toggle('maghrib');
      expect(record.maghrib, isTrue);
    });

    test('Rule 1: toggling a prayer that is on turns it off', () {
      const record = DailyPrayerRecord(dateKey: '2026-12-18', isha: true);
      expect(record.toggle('isha').isha, isFalse);
    });

    test('Rule 1: toggling twice gets you back where you started', () {
      final record = empty.toggle('asr').toggle('asr');
      expect(record.asr, isFalse);
    });

    test('Rule 2: only the named prayer changes', () {
      final record = empty.toggle('fajr');
      expect(record.fajr, isTrue);
      expect(record.dhuhr, isFalse);
      expect(record.asr, isFalse);
      expect(record.maghrib, isFalse);
      expect(record.isha, isFalse);
      expect(record.tahajjud, isFalse);
      expect(record.duha, isFalse);
      expect(record.witr, isFalse);
    });

    test('Rule 2: the date stays the same', () {
      expect(empty.toggle('fajr').dateKey, equals('2026-12-18'));
    });

    test('Rule 3: the original record is not changed', () {
      empty.toggle('fajr');
      expect(empty.fajr, isFalse);
    });

    test('Rule 4: capital letters in the key do not matter', () {
      expect(empty.toggle('FAJR').fajr, isTrue);
      expect(empty.toggle('Dhuhr').dhuhr, isTrue);
    });

    test('Rule 5: "duha" and "ishraq" both toggle duha', () {
      expect(empty.toggle('duha').duha, isTrue);
      expect(empty.toggle('ishraq').duha, isTrue);
    });

    test('Rule 6: an unknown key changes nothing', () {
      const record = DailyPrayerRecord(dateKey: '2026-12-18', fajr: true);
      final result = record.toggle('lunch');
      expect(result.fajr, isTrue);
      expect(result.farzCompletedCount, equals(1));
      expect(result.sunnahCompletedCount, equals(0));
    });
  });
}
