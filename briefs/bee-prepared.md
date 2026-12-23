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
- New in this version, so please try them on the way, and say in the report whether each worked:
  - The app moved to a new version of the tools it is built with. Look for anything that looks broken or feels slow: the
    start, sheets opening and closing, typing with the keyboard up, choosing dates, dragging and swiping rows.
  - From an open form that offers Pluss, go to the Pluss page and back: the form should be there again.
  - An advice topic or a "Krise nå?" page: scroll down; its title should stay readable at the top.
  - The same food's kcal on Lager and on Beredskap (with only that food added) should be the same number.
  - With Pluss: a thing's own extra reminder ("Påminnelser om denne"), and the reminder's time in Innstillinger: are the
    wheels easy to read, also in dark mode?
- Out of scope, not bugs here: scanning a barcode (needs a real camera), a reminder arriving on its day, printing,
  and sharing a file to another phone. Tapping a shelter opens the phone's map app: come back with back.
- On an Android phone or tablet you can turn the screen with `adb shell settings put system accelerometer_rotation 0`
  and `adb shell settings put system user_rotation 1` (0 is upright again). A phone should stay upright; a tablet
  should turn and fill the screen.
- Decided already, please do not report: the app is only in Norwegian and English, and water past its date still
  counts (it is changed for the taste only).
