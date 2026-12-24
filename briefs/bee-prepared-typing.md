# Brief: Bee Prepared, one fault only: the field that lets go while typing

Read AGENT_BRIEF.md first: its tools, rules and final report files all apply. Only the mission changes: you do not explore the app.

The fault: on a wide, low screen (a small tablet held sideways) the field being typed in sometimes loses its focus. The keyboard stays
up, and what is typed goes nowhere until the field is tapped again. Seen in 3 of 4 tries by one tester and never in 30 by another. We
want to know when it happens, how often, and what the phone says at that moment.

1. Set up the app as quickly as possible (skip the intro slides), then hold the tablet sideways:
   `adb shell settings put system accelerometer_rotation 0; adb shell settings put system user_rotation 1`.
2. Go to Lager (Storage) and add a food with "+ Legg til" → Mat (Food). Write a script `try.sh` for one try, so all are alike: clear the log
   (`adb logcat -c`), tap the name field, wait 0.7 s, `adb shell input text Hermetikk`, wait 0.7 s, then save
   `adb shell uiautomator dump` (which node has focused="true", and the field's text) and `adb shell dumpsys input_method | grep -E
   "mServedView|mInputShown|mCurFocusedWindow"`. A try fails when the text is not in the field, or no field has the focus.
3. Do at least 40 tries, ten of each: (a) the form just opened, the name field first; (b) from the name with the keyboard bar's "›" to
   the next fields, a number typed in each; (c) the field tapped while the keyboard is still on its way up (no wait); (d) water: "+ Legg
   til" → Vann (Water), the amount. Close the form without saving between tries, and empty the field first if it has text.
4. At every failure, before touching anything: a screenshot, the dump, and `adb logcat -d -t 400 > results/<persona>/fail-<n>.txt`. Then
   tap the field again and note whether typing works.
5. If none of the 40 fail, turn the tablet upright and back while the keyboard is up, and do ten more of (a).

In `report.md`: a table with the number of tries and failures for each of a, b, c, d; what was the same for the failures (the first
field after opening? the keyboard just coming up? a field at the bottom of the screen?), and the lines of the log from the second
before each failure that mention focus, the keyboard (ImeTracker, InputMethodManager) or the app. Judge only what you saw.
In `findings.json`, `issues` has this one fault, or is empty if you never saw it, and `"note"` says the counts.
