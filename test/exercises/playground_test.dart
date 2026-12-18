// ignore_for_file: avoid_print

// A playground for the "Predict" step of Exercise 1.
//
// 1. Read each print line below and write down what you think it will print.
// 2. Then run:  flutter test test/exercises/playground_test.dart
// 3. Compare. Any surprise is worth asking Claude about.
//
// You can add your own print lines here to try things out. Nothing in this
// file is checked, so you can't break anything.

import 'package:flutter_test/flutter_test.dart';
import 'package:neki/features/namaz/models/prayer_tracker_model.dart';

void main() {
  test('playground', () {
    const r = DailyPrayerRecord(dateKey: '2026-12-18', fajr: true);

    print('A: ${r.fajr}');
    print('B: ${!r.fajr}');
    print('C: ${r.copyWith(dhuhr: true).dhuhr}');
    print('D: ${r.copyWith(dhuhr: true).fajr}');
    print('E: ${r.copyWith().dateKey}');
    print('F: ${'IsHa'.toLowerCase()}');
    print('G: ${r.isCompleted('FAJR')}');
    print('H: ${r.isCompleted('ishraq')}');
    print('I: ${r.isCompleted('lunch')}');

    final copy = r.copyWith(fajr: false);
    print('J: ${r.fajr} ${copy.fajr}');
  });
}
