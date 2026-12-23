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
- First of all, right after setting up (and Pluss, if your goal says so), the job with your name on it. Nobody has tried
  these yet, so give each a real try, take screenshots, and say in the report how it went, step by step. Then your goal.
  - erik: add a food with a date. Open it again: at the bottom of its form, "Påminnelser om denne", choose an extra reminder
    and see that it is still chosen when you open it again. Then Innstillinger → the reminders' "Endre": change the day and
    turn the wheels to 18:45. Are the wheels easy to read in the dark, and is the time you chose the one shown after?
  - olav: with two spots at home, drag a thing by its ≡ badge to the other spot (press, hold about half a second, then move
    slowly), then swipe a row left and take one out. Did the thing end up where you let go? Do the same with water.
  - maria: choose dates with the wheels for each food: one past, one next week, one next year. Is the date you turned to the
    one shown? Change one date and remove one. Then see that Beredskap's "Utløpsdatoer" and its list say the same.
  - magnus: the phone is dark; in Innstillinger choose "Lys", then look at the clock and battery at the very top on
    Innstillinger, on Hjem after going back, on another tab, on "Krise nå?" and with a sheet open, in both styles. They
    should be dark on every light page, and light again with "Mørk". Then a thing's "Påminnelser om denne" and the
    reminder time's wheels in Innstillinger, in the dark.
  - lily: the very first screen: wait three seconds without touching it. The first slide should nudge a little to the left
    and come back to the middle by itself, no text cut at the sides; take screenshots at once and after three seconds.
    Later, add a food with a date from the wheels, open it again and change the date, then swipe its row left in Storage.
- New in this version, so please look at them on the way, and say whether each worked:
  - Two styles to choose between, Bikube and Ren (Pure in English); there used to be a third.
  - On an iPhone: the chosen tab's name at the bottom should be as easy to read as the others, in both styles, light and dark.
  - Beredskap: "kcal" should never stand alone on a line under "Mat".
  - After a shopping trip (Pluss), a food sold by weight ("Havregryn: minst 1 kg") shows that line under its weight field.
- Out of scope, not bugs here: scanning a barcode (needs a real camera), a reminder arriving on its day, printing,
  and sharing a file to another phone. Tapping a shelter opens the phone's map app: come back with back.
- On an Android phone or tablet you can turn the screen with `adb shell settings put system accelerometer_rotation 0`
  and `adb shell settings put system user_rotation 1` (0 is upright again). A phone should stay upright; a tablet
  should turn and fill the screen.
- Decided already, please do not report: the app is only in Norwegian and English, and water past its date still
  counts (it is changed for the taste only).
