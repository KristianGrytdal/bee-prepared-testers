# Brief: Bee Prepared (household emergency storage, Norway, works offline, no account)

Read AGENT_BRIEF.md first: its tools, rules and final report all apply.

The app keeps track of a household's emergency storage against the Norwegian authorities' advice (7 days of water
and food). There is no account and no sign-in: everything stays on the phone. With a Norwegian phone it is in
Norwegian; quote its text exactly in your report.

- First launch: three intro slides (they can be skipped), language and look, then the household (people, pets).
- Free or Pluss: your goal decides which version you test, and your report says which one on its first line
  ("Version: free" or "Version: Pluss").
  - Your goal says to buy Pluss: do it early (Innstillinger → Pluss). "Kjøp" is a free test purchase in this build. Then
    use what it opens: storage places and spots, the shopping list, an extra reminder, several households. Is anything
    you paid for still locked, or still advertised to you?
  - Otherwise you are someone who will not pay: never buy it. Open at least three things that ask for Pluss (such as a
    new storage place, help with what to buy, an extra reminder). Is it clear what each gives and what it costs, and easy
    to get back from? Is anything you need to be safe locked? Do the offers get in the way?
- Allow location and notifications when the app asks, but try saying no once too, and check that the app then
  says what to do.
- As your persona, aim for your goal, and look on the way at:
  - Home: the days, "Neste steg", and the red "Krise nå?" bar.
  - Lager: adding water and food with "+ Legg til", giving a date, opening a thing again to change it; with spots,
    dragging a thing by its ≡ badge to another spot, and swiping a row left to take it out.
  - Beredskap: Beredskapslista, ticking a task and adding a line's thing.
  - Krise nå? → "Sirenene går" → "Finn nærmeste tilfluktsrom": shelters near where the phone is.
  - Husstand: adding a person; Innstillinger: text size, dark mode, reminders.
- First of all, right after setting up (and Pluss, if your goal says so), do your goal, then the job with your name on it.
  Give each a real try, take screenshots, and say in the report how it went, step by step.
  - torbjorn, per, oliver (tablets sideways): in Storage, tap a row: its form should open on the right, the list still on the
    left. Change its name without saving, then tap another row: does it ask, and do "Keep editing", "Discard" and "Save" each
    do what they say? With nothing open, does the right side show what expires first? Turn the tablet with something typed:
    is it still there? Drag a thing to another spot, and add a food with "+ Legg til", all sideways, with the keyboard up.
  - hilde, frida, nora, solveig, mia: turn the tablet on each of the four tabs and on Beredskapslista, the crisis plan, the
    advice, "Krise nå?" and Innstillinger. Two columns sideways, one upright: is anything cut, overlapping, stretched, out of
    order or strangely empty? Is it clear what to read first?
  - maria, leif: `adb shell cmd device_state print-states` lists the folding phone's states, and `adb shell cmd device_state state <n>`
    folds and opens it (`state reset` after). Fold it on Home, in Storage and with a half-filled form open. Closed, it should
    look like any phone; open, like a small tablet; also turned.
  - hilde, erik, james (PDF): the crisis plan's last part prints the binder. Choose what to print, press print, and in Android's
    print window choose "Save as PDF" at the top, then the round PDF button, and save it in Downloads. Then
    `adb pull "/sdcard/Download/<name>.pdf" results/<persona>/binder.pdf` and Read it (with `pages`, ten at a time). Judge it as
    the person who will use it on paper in a power cut: is each page's purpose clear, the text large enough, anything cut at
    the edges, split badly between pages, empty, or in the wrong language? What would you miss? Give the page numbers.
    Back in the app: does its question about whether it was printed make sense?
  - emma: the same on the iPhone: the print window's own preview; swipe through its pages, and judge them the same way.
  - erik, sara (widget): go to the phone's home screen (`adb shell input keyevent KEYCODE_HOME`), press and hold an empty place
    (`adb shell input swipe X Y X Y 1500`), open Widgets, find Bee Prepared, and put both its widgets out (press and hold, then
    drag: `adb shell input draganddrop X1 Y1 X2 Y2 2000`). Do they show the same days as the app? Add water in the app, wait a
    few seconds, and look again. Does a tap open the app? Never more than ten tries at placing them.
  - tor, sara (no network): `adb shell cmd connectivity airplane-mode enable` (and `disable` after). Everything but the links
    should work. tor: `adb shell am force-stop no.combwise.lageret` with a form half filled in, then open the app again
    (`adb shell monkey -p no.combwise.lageret -c android.intent.category.LAUNCHER 1`): what was saved must still be there.
  - james (app lock): `adb shell locksettings set-pin 1234` gives the test phone a screen lock. Turn on the lock in the app's
    Settings, close the app by force and open it: it should ask for the phone's lock (type 1234 with `adb shell input text
    1234` and `adb shell input keyevent 66`). Turn it off after, and `adb shell locksettings clear --old 1234`.
  - mads (moving things): hold the badge with ≡ for a moment, then drag: `adb shell input draganddrop X1 Y1 X2 Y2 2500`. Does the
    thing follow the finger, is it plain where it will land, and does it land there? With several of one thing, does it ask how
    many? Swipe a row left for "Take out". Does the list still scroll when the finger starts on a row?
  - felix (without colours): is every state said by words or a sign too? Look at Beredskap, Lager and "Se over" (See to).
  - ruth (a copy of everything): on the share sheet choose a way that saves it on the phone (Files or Drive may be missing; then
    `adb shell ls /sdcard/Download`), and pick that file when the app asks. Does it say what will happen before it does it? Is
    everything back, the medicines and the animals too? Is it clear how many days each animal's food lasts?
  - helen (two households): is it always clear whose storage is on the screen? Does anything from one show up in the other?
  - olav, kari, frida: is anything you paid for still locked, or hard to find? Would you say it was worth 79 kr?
  - sara, kari (sharing): "Del og hent" (Share and receive): how far do you get, and is it clear what the other person gets?
  - magnus: on light pages the clock and battery at the top should be dark, on dark pages light, on every tab, page and sheet.
  - ingrid, grace: the largest text. Is any word split in two, any button out of reach, anything one can't scroll to?
  - astrid, henrik: is anything you were asked for unclear, or asked for twice?
- New in this version, so please look at it on the way, and say whether each worked:
  - Tablets: the tabs are down the left side when held sideways (Android), pages have two columns, and Home has two more cards.
  - A thing in Storage lifts for dragging only after its ≡ has been held for a moment, so scrolling the list never moves one.
  - A regular medicine with none at home shows as a line in Storage; the add form keeps its place when you go on to Pluss.
  - A fold opened near the bottom of a form scrolls into view.
- Out of scope, not bugs here: scanning a barcode (needs a real camera), a reminder arriving on its day, a real printer,
  and sending a file to another phone. Tapping a shelter opens the phone's map app: come back with back.
- Android: turn the screen with `adb shell settings put system accelerometer_rotation 0` and `adb shell settings put system
  user_rotation 1` (0 is back again). A phone should stay upright; a tablet or an open folding phone should turn and fill the
  screen. iPad: `bash scripts/ios/gesture.sh rotate left` turns it sideways, `rotate right` back; take a new screenshot after.
- The app's own text size, light or dark, and style (Bikube, or Ren, called Pure in English) are in Innstillinger (Settings,
  the gear on Home) and in the intro's language and look step.
- Decided already, please do not report: the app is only in Norwegian and English, and water past its date still
  counts (it is changed for the taste only).
