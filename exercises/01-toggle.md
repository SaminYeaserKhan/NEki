# Exercise 1: `toggle`

**Rung 4: fill in the blank** · about 45–90 minutes · Dart

In the prayer tracker on the Namaz screen, you tap a prayer to mark it done, and tap it again
to undo. The function behind that tap is `DailyPrayerRecord.toggle`. Its inside has been
removed, and you're going to write it.

**Files**

| File | What it is |
|---|---|
| `lib/features/namaz/models/prayer_tracker_model.dart` | Where you write your code (look for `EXERCISE 1`) |
| `test/exercises/exercise_01_toggle_test.dart` | The tests for this exercise, one per rule |
| `test/exercises/playground_test.dart` | A scratch file for step 2 |

---

## Step 0: Get set up (5 min)

On your computer, inside your NEki folder:

```bash
git fetch origin claude/dazzling-keller-no6a9m
```

```bash
git checkout claude/dazzling-keller-no6a9m
```

```bash
flutter pub get
```

Now run the exercise tests. **They should fail**, which is expected:

```bash
flutter test test/exercises/exercise_01_toggle_test.dart
```

Look at the output and find the words `UnimplementedError: Exercise 1`. That message comes from the
`throw` line in `toggle`. Getting used to reading test output like this is half of debugging.

---

## Step 1: Explain (15 min)

Open `prayer_tracker_model.dart` and read `isCompleted` and `copyWith`. They sit just above
`toggle`. Answer these in your own words. Write your answers at the bottom of this file, under
**My answers**.

1. What does `prayerKey.toLowerCase()` do, and why is it there?
2. In `isCompleted`, `case 'duha':` and `case 'ishraq':` sit on top of each other with only one
   `return`. What does that do?
3. In `copyWith`, what does `fajr ?? this.fajr` mean? If you call `copyWith(fajr: true)`,
   which fields change and which stay the same?
4. Every field in the class is `final`. What does that stop you from doing?

Don't ask AI for the answers. Ask it only if you've written an answer and want to check it.

---

## Step 2: Predict (10 min)

Open `test/exercises/playground_test.dart`. For each line from `A` to `J`, write down what you
think it will print. **Write all of them before you run anything.** Then run:

```bash
flutter test test/exercises/playground_test.dart
```

How many did you get right? For every one you got wrong, work out why before you move on.

---

## Step 3: Write `toggle` (30–60 min)

Read the comment above `toggle`. It lists six rules. Delete the `throw` line and write the
function.

Run the tests after every small change, not just at the end:

```bash
flutter test test/exercises/exercise_01_toggle_test.dart
```

Fix **one failing test at a time**. Each test name says which rule it checks. When a test
fails, read the `Expected:` and `Actual:` lines. They tell you what the test wanted and what
your code gave instead.

### Hints

Open one at a time, and only after you've been stuck for 15 minutes.

<details>
<summary>Hint 1</summary>

There's a function in the same file that already reads `prayerKey` and does something
different for each prayer. Its shape is very close to what you need.

</details>

<details>
<summary>Hint 2</summary>

You can't write `fajr = !fajr`, because the fields are `final` (that's rule 3). Which function
in this class gives you a **new** record with one field changed?

</details>

<details>
<summary>Hint 3</summary>

Solve it for one prayer first. If the key is `'fajr'`, return a copy where `fajr` is the
opposite of what it is now. In Dart, the opposite of a `bool` is written with `!`.
Get the Rule 1 tests passing for fajr, then add the other prayers.

</details>

<details>
<summary>Hint 4 (the skeleton)</summary>

```dart
switch (prayerKey.toLowerCase()) {
  case 'fajr':
    return copyWith(fajr: /* the opposite of fajr */);
  // ...one case for each prayer...
  default:
    return /* what do you return when nothing should change? */;
}
```

</details>

---

## Step 4: See it work in the app (10 min)

When all the tests pass, follow a tap from the screen down to your code:

1. `lib/features/namaz/screens/namaz_screen.dart`, around line 1505: `onTap` calls `togglePrayer`.
2. `lib/features/namaz/providers/prayer_tracker_provider.dart`, line 89: `togglePrayer` calls
   **your** `toggle`, puts the result in `state`, then saves it as JSON with `SharedPreferences`.
3. Run the app, open Namaz, and tap a prayer in the tracker. That's your code running.

Then run the whole test suite. The two older tests in `test/prayer_tracker_test.dart` that use
`toggle` should pass now too:

```bash
flutter test
```

---

## Step 5: Reflect (10 min)

Write short answers under **My answers**. These questions have no single right answer. I'm
looking for your reasoning.

5. Why does `toggle` return a new record instead of changing the old one? Hint: look at line 96
   of `prayer_tracker_provider.dart`, where it sets `state = ...`, and think about how the
   screen knows when to redraw.
6. Rule 6 says an unknown key quietly changes nothing. Is that a good idea? When could it hide
   a bug? Would throwing an error be better?
7. `isCompleted` and `toggle` both list the same eight prayers. If Neki added a ninth prayer,
   how many places would you have to change? What could go wrong?

---

## Step 6: Compare, then get a review

Only after the tests pass, compare your version with the original:

```bash
git diff main -- lib/features/namaz/models/prayer_tracker_model.dart
```

Different isn't wrong. Can you say whether yours or the original is easier to read, and why?

Then commit and push your work:

```bash
git add -A && git commit -m "Exercise 1: write toggle" && git push
```

Tell Claude **"review exercise 1"**. I'll read your code and your answers, and ask you to
explain a couple of lines. That's practice for the same questions in an interview.

---

## My answers

1. The `prayer.key.lower` to lowercase is there to convert every key to lowercase, obviously, and it is there to prevent any mismatch so that capital keys Asrand lower case asr means the same thing. 
2. Both cases should return only one thing because these are the same thing in most scholars' deductions. 
3. I don't fully understand this, but I assume if it checks if the are there any records of fajr being completed by the user. And if the records are there, it returns the records and the count. The copy with fuzzer: true returns the fuzzer counts of the user. 
4. I think final classes make it so that I can't make changes in the states or data of the class. 
5.
6.
7.

**Playground predictions (A–J), and how many I got right:**

**What I got stuck on:**
