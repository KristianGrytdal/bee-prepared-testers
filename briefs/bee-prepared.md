# Brief: Bee Prepared (household emergency storage, Norway, works offline, no account)

Read AGENT_BRIEF.md first: its tools, rules and final report all apply.

The app keeps track of a household's emergency storage against the Norwegian authorities' advice (7 days of water
and food). There is no account and no sign-in: everything stays on the phone. With a Norwegian phone it is in
Norwegian; quote its text exactly in your report.

- First launch: three intro slides (they can be skipped), language and look, then the household (people, pets).
- Pluss: in this test build "Kjøp" on the Pluss page is a free test purchase. Use it (Innstillinger → Pluss) so
  the Pluss parts open (storage places and spots, the shopping list, several households).
- Allow location and notifications when the app asks, but try saying no once too, and check that the app then
  says what to do.
- As your persona, aim for your goal, and look on the way at:
  - Home: the days, "Neste steg", and the red "Krise nå?" bar.
  - Lager: adding water and food with "+ Legg til", giving a date, opening a thing again to change it; with spots,
    dragging a thing by its ≡ badge to another spot, and swiping a row left to take it out.
  - Beredskap: Beredskapslista, ticking a task and adding a line's thing.
  - Krise nå? → "Sirenene går" → "Finn nærmeste tilfluktsrom": shelters near where the phone is.
  - Husstand: adding a person; Innstillinger: text size, dark mode, reminders.
- Out of scope, not bugs here: scanning a barcode (needs a real camera), a reminder arriving on its day, printing,
  and sharing a file to another phone. Tapping a shelter opens the phone's map app: come back with back.
- On an Android phone or tablet you can turn the screen with `adb shell settings put system accelerometer_rotation 0`
  and `adb shell settings put system user_rotation 1` (0 is upright again). A phone should stay upright; a tablet
  should turn and fill the screen.
- Decided already, please do not report: the app is only in Norwegian and English, and water past its date still
  counts (it is changed for the taste only).
