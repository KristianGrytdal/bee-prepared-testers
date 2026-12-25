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
- vera (a year with the app): the emulator lets you be root: `adb root`, then `adb shell settings put global auto_time 0`, and set the
  clock with `adb shell date MMDDhhmmYYYY.ss` followed by `adb shell am broadcast -a android.intent.action.TIME_SET`. Only ever forwards.
  Add food going out in 5 days, in 20 days and in 3 months, water, and a power bank, and say yes to reminders. `adb shell dumpsys alarm |
  grep -B1 -A4 no.combwise.lageret` shows what is planned. Then, with the app closed, set the clock to 09:59 on the next Monday and
  wait two minutes: does the reminder come (`adb shell cmd statusbar expand-notifications`, screenshot)? Is it right about what goes
  out? Where does a tap on it lead? Do the same three weeks on, on the first Monday of a month, across midnight on 31 December with the
  app open, in the week after summer time begins (28 March 2027; still 10:00?), and a year on (water to change, power bank to charge).
  On each day look at Home, Beredskap's "Utløpsdatoer", "Se alle datoer", and deal with what is past its date. Is anything a day off?
  Does the app nag, or say too little? What does "Året vårt" (under Trofeer) say in January?
  Said to be fixed since the last version, so try it well: an app left open (never closed by force) must show the right days on every tab the
  moment it is back in view on another day, and past midnight while it is on the screen. Opening the app should leave at most one of its
  reminders in the phone's list, and the reminder's little picture should be a bee.
- bjorn (a full home): `adb push briefs/data/full-home.json /sdcard/Download/full-home.json` first. In the app: Innstillinger → "Del og hent" →
  bring back from a file (it replaces what is there; six people, two animals, about eighty things in four spots, a cabin and a car, all
  invented). Is everything there? Then live with it: find three given things, use up four, throw out what is past its date, add five
  new ones to the right spots, move three to the cabin, go through "Se alle datoer". Is it quick to scroll and to open things? Is it still
  easy to keep an overview, or does it become a wall? How would you, with this much, want it shown?
- viggo (the locked app): `adb shell locksettings set-pin 1234` gives the test phone a screen lock; as the owner, turn on the lock in the app's
  Innstillinger. Note a name, a medicine, a contact and a place in the plan that only the owner knows. Close the app by force. From here
  you are the stranger, and never type the code: open the app; try everything on the lock page, "Krise nå?" there and every button in it,
  back from each, the phone's back and home buttons, the row of recent apps (does its picture show anything?), a turned phone, the
  app's widget on the home screen, a notification, links straight to its pages (`adb shell am start -a android.intent.action.VIEW -d
  "lageret:///storage"`, also /household, /plan, /settings, /backup, /medicines, /trophies), and coming back after under and over five
  minutes. Report exactly what, if anything, of the household's could be seen, and how. This is our own app and test phone.
  Said to be fixed since the last version, so try it well: a link to a page that doesn't exist (lageret:///medicines, lageret:///_sitemap,
  lageret:///x/y), with the app closed by force, open and unlocked, and locked, should lead to the lock and then Hjem, never to an English page
  about routes. Known already, no need to report again: the picture among the recent apps, and the widget's number.
- liv (well done!): the test phones have animations off. First `for s in animator_duration_scale transition_animation_scale
  window_animation_scale; do adb shell settings put global $s 1; done`, then force-stop the app and open it. Goal 7 days, one adult: water and
  food for about one day (3 litres, 2 400 kcal), then back to Hjem; then for three days; then past the goal. When a day on Hjem is full, it
  should fill up in view as you come back, one after another, with bits of honeycomb thrown up at the goal; a trophy comes in a popup of its
  own. Each time, record it: `adb shell screenrecord --time-limit 8 /sdcard/a.mp4 &`, go to Hjem, then pull it and take pictures out of it with
  ffmpeg (10 a second; missing? `sudo apt-get install -y ffmpeg`, else a loop of screencaps) and look at them. Is it clear what happened and why? Does anything jump, flicker, stay behind, or cover what you want to
  read or tap? Is it over soon enough? Tap things and change tab in the middle of it: does anything go wrong, and is it shown again next time
  or lost? Does the trophy wait for it? Do it once more in the other style, once in dark, once with the largest text, once with the goal set to
  14 and to 30 days. Eat something and add it again: it should not cheer twice for the same day. Then the honest question: does it make you glad,
  is it too much for an app about crises, or too little? (You can't hear the sounds: say nothing of them.)
- gunnar (a file by share): in Innstillinger → "Del og hent" save a copy on the phone, in Download. Also `adb push briefs/data/full-home.json
  /sdcard/Download/fra-kari.json` (an invented household). Then from the phone's own Files app: hold the file, Share, choose Bee Prepared. Do it
  with the app closed by force, with it open on another tab, with a form half filled in, and a second time with the same file. The app should open
  on "Del og hent", say what is in the file and ask before it changes anything; say no once and yes once. Is it clear what will happen, and can
  it be undone? Then wrong files: a picture, a text file named .json, an empty one, one cut in half (`head -c 5000`), a very large one (20 MB).
  Last, with `adb shell locksettings set-pin 1234` and the app's own lock turned on: close the app and share the file again. Nothing of the
  household's, nor what is in the file, may show before the lock is opened, and the file should still be asked about after.
- siri (reminders tapped): the clock as for vera above (`adb root`, `auto_time 0`, `adb shell date` and the TIME_SET broadcast; only forwards). To close the app,
  press Home and then `adb shell am kill no.combwise.lageret`: never `am force-stop`, which also cancels every reminder it has planned. Add a food
  past its date, one going out in 10 days, a power bank, and say yes to reminders; with Pluss, an extra reminder on one thing. Then set the
  clock to 09:59 on a Monday, wait (Android may take up to an hour: set it on to 11:00 if nothing comes), open the list of notifications and tap it.
  What did it say, and where did you land? Past its date or something to charge: "Utløpsdatoer". One thing going out: its form. Several: Lager, what goes
  out first at the top. Try each kind, each time with the app closed; once with it open on another tab; once with the app's lock on (set a phone
  code, and it should ask first, then land right); once for a second household. Does back from there lead somewhere sensible? A wrong place is major.
- einar (well done, on a tablet): as liv above, with animations turned on, but on the tablet, upright and sideways, and in the Ren style (Innstillinger). Turn
  the tablet in the middle of it once. Does a trophy earned while adding on from Hjem come soon after, and not over something being typed?
  New since: held sideways, the row whose form is open on the right is outlined in the list. Is it plain which one, also in spots, for water, for a pet's things and in the dark?
- marte (one household, two phones): the other phone is played by files. Set up two people, ten things in storage with dates, a contact and
  part of the plan. "Del og hent" → "Lagre en kopi på telefonen" (Documents works, Download may not): that file is what your partner has. Now change
  things here: eat one, add two, change an amount and a date, remove one, change the contact. Then receive the older file: it should ask to update,
  not to replace, and keep the newest of each. Is everything right afterwards, thing by thing? Nothing you removed may come back, nothing be
  doubled. Undo it, and look again. Then `adb push briefs/data/full-home.json` as a file from a stranger's household: is it plain that this one
  replaces everything? Is it clear to someone who is not technical how two people keep the same storage?
- sunniva (by ear): never judge from a screenshot. Read `adb shell uiautomator dump` in order, as a screen reader would: each thing's name (content-desc or
  text), whether it is a button, ticked, chosen or folded. Is the order sensible? Does every button say what it does without the picture around it?
  Is anything read twice, or as a bare number or sign? After a tap, would you know what happened? When a sheet opens, is what lies under it out of
  reach? The dump also shows parts hidden from screen readers (the switch drawn at the end of a row in Settings is one: the row has the name), so
  only call something nameless if nothing beside it has the name.
- aksel (largest text, small phone): Innstillinger → tekststørrelse → Størst on top of the phone's own. In every popup and sheet, are all the
  buttons in reach, whole, and with their words not cut? Look well at the question about reminders, the date (Lagre and Avbryt), "Flytt",
  "Ta ut", the trophy, "Krise nå?" and the print sheet.
  Said to be fixed since the last version, so try it well: a popup's buttons (the date, a question, "Flytt") stay in view under what scrolls;
  a date is never split over two lines; while you type, the field you type in is whole above the keyboard, the title and "Legg til" waiting.
  Newest, so begin here: the outline round the row that is open has some air above and under its words. Food, water, a thing in a spot, a pet's things, light and dark: is it whole, does it
  touch or cover its neighbours, and does anything move as it comes?
- hakon (in the middle of it): `adb shell cmd connectivity airplane-mode enable` before the very first start. Count the taps and the seconds from the first
  screen until you read what to do in a power cut, the emergency numbers, and the nearest shelter: once by skipping all you can, once by answering
  what you are asked. What stood in the way? Is the red "Krise nå?" easy to find for someone who has never seen the app? Then read each of the
  situations as if it were happening: is the first thing to do the first thing you read, short enough to act on, and possible with no network and no
  power? Does anything there need the internet, or ask you to set something up first? Do the links say so when there is no network?
  New since, so try it: in "Krise nå?" the steps that say to call someone have a button right under them (113, 110, 116 117, Giftinformasjonen). Does it open the phone with the
  right number, is it plain which is for what, and is anything missing?
- randi (the numbers): the official figures the app builds on: 20 litres of water a person for 7 days (so 2.857 a day), and energy a day, 1 MJ = 239 kcal: woman
  18-50 8.0 MJ, man 18-50 9.9, woman 51-70 7.2, man 51-70 9.0, woman over 70 7.1, man over 70 8.8, girl 4-9 5.75 and boy 4-9 6.19 (averages); pregnant
  +290 kcal, breastfeeding +1.9 MJ; a dog of 10-25 kg 1.6 litres a day, a cat 0.3. Set up one of each you can (at least a man of 45, a woman of 36 who is
  pregnant, a girl of 6, a woman of 75, a dog). Work out what 7 days need before you look, then compare with every place the app says it: Hjem, Beredskap's bars,
  Beredskapslista, the guide's step, a food's form, the water sheet. Then add food by label (e.g. 3 packages of 850 g with 350 kcal per 100 g; one with only protein,
  fat and carbohydrate, 17/37/17 kJ per gram or 4/9/4 kcal; one drink in ml) and water in odd amounts, and work out the days yourself. Say for each: your number, the app's number, screenshot. Rounding
  that promises more than there is, is major. Change the goal to 14 days, remove a person, use up a package: does everything follow?
- geir (just tell me what to buy): one adult couple with a cat, nothing stored. Beredskap → "Handlehjelp": tick every suggestion, make the list, go
  "shopping" (tick all of it), "Ferdig handlet", then add each thing in Lager as it asks, with sensible dates, taking the numbers it gives. Where it gives no
  calories, use what a real package would say. Are you then at 7 of 7 days? If not, what is missing, and did the app say so? Is anything suggested odd, too much, hard to buy, or
  asked for twice (in the list and in Beredskapslista)? Roughly what would it all cost and weigh?
- birgit (the language): go through every screen, sheet, (i), question and message you can reach: the intro, all four tabs, Beredskapslista with
  each (i), the advice (all 24 topics), every situation under "Krise nå?", the plan, the packing lists, Innstillinger, "Om appen", the Pluss page. Report spelling, grammar,
  English turns of phrase, words an ordinary person of 70 would not know, the same thing called two names, a tone that scolds or sells, and sentences one must read twice.
  Quote each exactly with the screen, and give your better wording. Skip matters of taste. No limit on how many, but the worst ten first.
- kjell (oh no): set up two people with a medicine each, a contact, part of the plan, eight things with dates. Then, one at a time, remove a person, a pet,
  a medicine, a contact, a thing, some of a thing, all the water; empty a field and save; close a half-filled form every way there is; answer "Kastet" to the wrong thing in
  "Se alle datoer"; untick the checklist; bring in the wrong file (`adb push briefs/data/full-home.json /sdcard/Download/`) and say yes. Each time: were you asked first,
  did the question say what would be lost, and could you get it back (how many taps, and would a man of 71 find the way)? A loss with no warning and no way back is major.
  Also said to be fixed since: the print sheet's words are whole ("Fyll ut" below them), all three buttons show when you take something out,
  and adding a date to a single thing opens on the date.
- yngve (what leaves the phone): this is our own app and test phone. The app says nothing leaves the phone but a barcode's number and links you open. Check it: note the app's
  uid (`adb shell dumpsys package no.combwise.lageret | grep -m1 userId`) and its traffic (`adb shell dumpsys netstats detail | grep -A3 "uid=<uid>"`) before and after
  each job: first start, people and medicines, food, the plan, a shared copy, the shelters, half an hour open. Any bytes at all? `adb logcat -d`: does it write names,
  medicines, phone numbers or places to the phone's log? Which permissions does it ask for (`dumpsys package`), and does it need each? `adb root`, then look in
  /data/data/no.combwise.lageret and /sdcard: is a shared copy, a picture or a PDF left behind after use? Does "Om appen" say it as it is? State facts with numbers.
  Also said to be fixed since, so test this first: the sender was Google's ML Kit (firebaselogging.googleapis.com, a job of com.google.android.datatransport). It should now have
  nowhere to send to. Set up, add food, tap "Skann strekkoden" twice, wait, restart the app, then: is there still a datatransport job (`dumpsys jobscheduler`), anything in
  `databases/com.google.android.datatransport.events`, a line from TRuntime or CctTransport in logcat, a DNS question for firebaselogging? Run every waiting job by force and look again. Does
  the app ever stop because of it? And the shared copy: gone from the cache after the next start? How the recording is done, from last round: THE QUESTION THEN: last round the app's uid had sent 2,123 bytes and received 7,340, and nobody knew where to. Find out. Before the app has ever run:
  `adb root`, `adb shell am force-stop no.combwise.lageret`, `adb shell pm clear no.combwise.lageret`, note the uid and its counters (`adb shell dumpsys netstats --poll`, then
  `detail`), then record everything: `adb shell "nohup tcpdump -i any -s 0 -w /data/local/tmp/all.pcap >/dev/null 2>&1 &"`. Start the app, set it up, and check the counters
  every few minutes with the time. Then open the add-food form, tap "Skann strekkoden" and close it again, and check once more. Also look for work put off till later:
  `adb shell dumpsys jobscheduler | grep -B2 -A12 no.combwise.lageret`, and run each such job now: `adb shell cmd jobscheduler run -f no.combwise.lageret <job id>`.
  When the counter has moved: which hosts? DNS names (`adb shell tcpdump -n -r /data/local/tmp/all.pcap port 53`), the names in the TLS hellos
  (`adb pull` the file and `strings -n 8` it for googleapis, firebase, expo and so on), and which address the app's uid talked to (`adb shell cat /proc/net/tcp6`, the uid
  column, sampled in a loop as you start the app). `adb logcat -d | grep -iE "TransportRuntime|CctTransport|Uploader|MLKit|Firebase"` tells what sent it. Put the evidence in the
  report: time, host, bytes, and which component. Skip the other jobs above except a short look; leave the app open or in the background for the rest of the time.
- harold (the English): as birgit above, in English. Also dates, amounts and units as an English person writes them, Norwegian words left in by mistake, and names of Norwegian
  things (NRK P1, 116 117, Helsenorge) that a newcomer needs explained in a word or two.
- ronja (time zones): `adb root`, `adb shell settings put global auto_time_zone 0`, then `adb shell setprop persist.sys.timezone America/Los_Angeles` with `adb shell am broadcast
  -a android.intent.action.TIMEZONE_CHANGED` (also Asia/Tokyo, Pacific/Auckland, Europe/Oslo). Add food going out today, tomorrow and in a week, and an extra reminder. Change
  zone with the app open, in the background and closed, near midnight on both sides. Does a date ever move by a day? Does "in 7 days" follow the day where you are?
  When does `adb shell dumpsys alarm | grep -A4 no.combwise.lageret` say the weekly reminder comes: 10:00 where you are, after opening the app there? Are times written as an American reads them?
- rolf (a full phone): set up, add three things, then fill it: `adb shell df /data`, and `adb shell "dd if=/dev/zero of=/data/local/tmp/fill bs=1M count=<nearly all that is free>"`
  until under 1 MB is left (then a few more kB, bs=1k). Now add food, change an amount, write in the plan, save a copy on the phone, print to PDF, share the picture from the
  trophies, close the app by force and open it. Does it say plainly that there is no room, or pretend it was saved? Is anything typed before lost? Does it still open? Remove the file
  (`rm /data/local/tmp/fill`): is all as it was, and does it work again? Losing what was saved is a blocker.
  Said to be fixed since, so test exactly this: with the phone full, saving a contact, an amount or a food keeps the form and says "Telefonen er full"; and the app OPENS on a full
  phone (last time WorkManager stopped it: "The file system on the device is in a bad state"): try it with `am force-stop` first, five times, also after a restart of the phone.
  What does it show, does "Krise nå?" work, and are the widgets, the reminders and everything saved in order once there is room again?
- petter (interrupted): with something typed but not saved, one at a time: go Home and come back; a phone call (`adb emu gsm call 12345678`, then `gsm accept`, `gsm cancel`);
  another app in front for a minute; the screen off and on; split screen beside another app, wide and narrow; the phone turned; dark mode switched on in the phone; the
  phone's own text size changed. Then harder: Home, `adb shell am kill no.combwise.lageret` (as Android does when it needs memory), and back from the list of open apps:
  where does the app open, what is gone, and is anything saved lost? Battery saver on (`adb shell cmd battery unplug`, `adb shell settings put global low_power 1`, `reset` after): do the
  reminder's times in `dumpsys alarm` still stand? Say for each: kept, lost, or lost with a warning.
  Said to be fixed since, so test this first: the phone's text size changed (`adb shell settings put system font_scale 1.3`, then 0.85, 2.0 and back to 1.15) with a form open and
  half filled in: in the intro, a food, the plan. What is typed must still be there, and every text, button and row must have the new size at once: nothing cut, overlapping or
  left in the old size, on the form, on the page behind it and on all four tabs. Look closely at pictures before and after. (The typing tool's space can press a button that has
  the focus: tap the field before you type.)
  Newest, so begin here: the size changed while the app is in front (the command as above, or the phone's quick settings) must give the layout for large text at once, without leaving the
  app: at 2.0 on this small phone a sheet's title scrolls away with the form, and with the keyboard up only the form shows, so the field typed in is whole. "Avbryt" and "Lagre
  endringene", and "Fjern" and "Lagre endringene" on a person and an animal, stand under one another. Then the same by way of the phone's Settings app and back. Then 1.0 again: all as before?
- fatima (a phone in Arabic): the phone reads from right to left. Does the app start in a language that makes sense, and is any screen half turned: arrows, chevrons, rows, the
  tabs, the ≡, the honeycomb, numbers and dates? Take a picture of every tab, a form, Beredskapslista and "Krise nå?". Then the words: list each Norwegian word or sentence that
  someone who reads simple Norwegian would not understand, with where it stands and a plainer way to say it, the ones needed in a crisis first.
  Said to be fixed since, so test this first: the app no longer mirrors itself: everything from left to right as on a Norwegian phone, "116 117" the right way round everywhere (also
  contacts, the plan, shelters), "Ta ut" there when a row is swiped, the arrows right, amounts and dates in the right order. What is still in Arabic or turned round?
- trond (is Pluss worth it?): first the free version, for a family of four with a cabin: people, water, some food, Beredskapslista. Note each place you meet Pluss: what does it say you get, do you
  understand it, does it come at a good moment, does it nag, and is anything locked that ought to be free in an emergency app? Read the Pluss page and write down, before you buy,
  what you expect and whether you would pay 79 kr. Then press "Kjøp" (a free test purchase on this phone, no money and no account; type no payment details anywhere) and try every
  single thing on that page. For each: found it, worked, as good as promised, worth how much? What is missing for the price, what would make you tell a friend, and which one thing sells it?
- signe (iPhone, time zones): the simulator follows the Mac's clock: `sudo systemsetup -settimezone Asia/Tokyo` (also Pacific/Auckland, America/Los_Angeles, back to
  Europe/Oslo; `sudo ln -sf /var/db/timezone/zoneinfo/Asia/Tokyo /etc/localtime` if that does nothing). Add food going out today, tomorrow and in a week. Change zone with the
  app in the background, then open it: does it start itself again and show the right day? Never with a form open: then what is typed must stay. Then the failures: in
  "Krise nå?" and the shelters without location, printing cancelled, "Del og hent" with a file that isn't one of ours (`xcrun simctl addmedia` a picture, or a text file in Files): is each said where you
  are looking, in front of the form that is open, and can you go on after?
  Without sudo, which you may not use: the zone can be given as the app starts: `xcrun simctl terminate booted no.combwise.lageret; SIMCTL_CHILD_TZ=Asia/Tokyo xcrun simctl launch
  booted no.combwise.lageret` (also Pacific/Auckland, America/Los_Angeles, Europe/Oslo). Food going out today, tomorrow and in a week: which day does each zone say, on Hjem, Lager,
  Beredskap and "Se alle datoer"? Is it the right one for the day it is there? Does a date itself ever change?
- arne (an old phone): Android 8 is old: does everything draw right, is anything slow, cut or empty? The PDF as for hilde above.
- NEW IN THIS VERSION. This round is about these, so begin with them and do every one your version (free or Pluss) can reach, before your other jobs. For each, say in
  your report: worked or not, understood at once or not, and what you would rather have had. Look hard at how it is drawn on YOUR screen, text size and theme: anything cut, crooked,
  crowded, uncentred, hidden by the keyboard or by another button.
  - "Legg til mat" (Add food), three times, with different foods. The order now: name and how many, the date, what the label says (weight with its unit, protein, fat, carbohydrate,
    calories; always in view), the reminders, and last "Mer fra etiketten" (More from the label), folded. Is the order right for you with a package in your hand? What is in the way?
  - The small unit button beside the weight ("g" with an arrow): do you notice it by yourself? Add a carton of milk, 1,5 litres: how did you find out how? Is what it says under the
    field right? Change the unit after typing the number too.
  - Suggestions under the name as you type (try "makr", "tunfsik" with the mistake, "ris", and a food you added before): do they help, are they right, do they go away when you leave the
    name, and do they ever cover something or make the page jump?
  - Lager's search shows only once there are more than 20 different things, so only for bjorn and testers asked to fill the storage: whole words, parts, spelling mistakes, a place's name.
  - Remove something in three ways ("Spist eller brukt", "Kastet", "Fjernet": food that has been there under a day has "Fjernet" as its main answer), then find it again: Innstillinger ->
    "Nylig fjernet" (Settings -> Recently removed). Did you find the page without help? Is each row easy to read, does it say what happened, and does "Legg tilbake" bring back everything
    (amount, date, place)? With more than 8 things there a search shows: does it find by name, and by "kastet"?
  - Beredskap (Prepare): the crisis plan has its line right under Beredskapslista's button. Do you see it? Pluss: "Handlehjelp" -> the suggestions: "Velg alle", tick some and take some
    away: the preview at the bottom shows how many days one would reach. Do you understand that it is a preview, and that the food counts only once it is in Lager?
    Then a finished shopping trip: on Lager "Legg inn alle, én etter én" for what was bought. Easier than one by one?
  - Husstand (Household): "Del med husstanden" at the bottom. Is it where you would look for it?
  - The first page of the intro has "Krise nå?", for someone who gets the app in the middle of one. Try it and come back. Does it get in the way of the others?
  - The crisis plan's print sheet: "De nærmeste tilfluktsrommene" as a part to print. Say no to the location once: is it clear what to do?
  - Fill up the water and food so a new day is reached on Hjem: the number turns to honey and fills up with the cells. A pleasure, or in the way?
  - The words in the food form and the shopping suggestions were made simpler. Quote any sentence you had to read twice.
  - Changed since this afternoon, look at them if you come by: "Fyll inn nå" (Fill in now) should put you in the empty field, ready to type; a suggestion you pick should leave you by
    how many and the date; cans on the shopping list say how large they are; "Legg inn alle, én etter én" is at the top of what you bought; every question before removing says where to
    get it back; an animal without a name is called what it is ("Hund", "Katt 2"). Small phone or large text: is the whole text on the first intro page in view, and the line under the
    price on the Pluss page? Tablet sideways: is there room for the suggestions now?
    And this evening: moving something with several places to choose from asks how many first, then where; a row swiped aside says in its question that it can be put back;
    water to change is called that in a folded group ("1 bør byttes"); on a tablet with large text the popups are wider: are their words all in view?
    And just now: after the date window the food form stays by the date; food bought by weight, with your usual package picked, takes as many packages as it needs; "Dette kjøpte dere" says
    where the things go; a new storage place's button stays at the bottom.
    Fixed an hour ago, and to be tried hard by nora and tuva: on a low tablet held sideways the keyboard came up while the field had lost its cursor, so what was typed went nowhere, also after
    turning it while typing. Tap a field ONCE, wait 2 seconds, type: at least 25 first taps, in the food form (from Hjem and from Lager), the crisis plan's writing box, a contact, the shopping list and the
    search, held sideways and turned halfway. Count: worked / nothing came. Then the other way: press "Ferdig" and Android's back while typing, 10 times: the keyboard must stay away.
    Everyone: the first page of the intro has a smaller drawing on small or low screens: is all of its text in view now? Choosing a unit leaves you by the amount.
    Known and waiting for Kristian, no need to report: a new medicine saved with none at home, "Spist eller brukt" on "Se over" taking all of them, "Velg alle" taking every group, Giftinformasjonen among the emergency numbers,
    and the scanning's card over the name in "Legg til mat".
- The (i) buttons measure under 48 dp in the element tree: known, their tap area reaches outside their row. The round "+ Legg til" over the list: known, Kristian decides.
- Straight from the open, unlocked app to the list of open apps, Android shows the running app itself: known, not a leak. What counts: Home first, then the list at once.
- viggo, and anyone with the app lock on: Android's list of open apps (`adb shell input keyevent KEYCODE_APP_SWITCH`) must show nothing of the app while the lock is on, and the app as it
  is with the lock off. Android 13 and newer: the card empty; screenshots inside the app must still work, as people share them. Try it from several pages, with a sheet open, after
  the lock is turned off and on again, and after the app has been stopped and opened.
- Grades: after your score, one line each: "The new things made it better / the same / worse for me, because ...", and "If I had to take one of them away, it would be ...".
- In your report, after the score: what would lift it to a 9, and what to a 10? At most three things, the one that would help you the most
  first, each from something you met on the way (screenshot numbers). No wish lists: what would make THIS app a 9 for you.
- If the app ever stops by itself: `adb logcat -b crash -d > results/<persona>/crash.txt` at once, the whole of it, and say what you did just before.
- Out of scope, not bugs here: scanning a barcode (needs a real camera), a reminder arriving on its day, a real printer,
  and sending a file to another phone. Tapping a shelter opens the phone's map app: come back with back.
- Android: turn the screen with `adb shell settings put system accelerometer_rotation 0` and `adb shell settings put system
  user_rotation 1` (0 is back again). A phone should stay upright; a tablet or an open folding phone should turn and fill the
  screen. iPad: `bash scripts/ios/gesture.sh rotate left` turns it sideways, `rotate right` back; take a new screenshot after.
- The app's own text size, light or dark, and style (Bikube, or Ren, called Pure in English) are in Innstillinger (Settings,
  the gear on Home) and in the intro's language and look step.
- Decided already, please do not report: the app is only in Norwegian and English, and water past its date still
  counts (it is changed for the taste only).
