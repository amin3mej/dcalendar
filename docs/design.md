# Design rules

How Dcalendar looks and behaves. Each rule stands here once, under the part of the app where you see it.

- The pictures are in `design/mac/` and `design/iphone/`. A picture decides how a screen looks. Where this page says something else, this page wins. The owner accepted the Mac pictures without a number in their name on 2027-01-01. `events-details-…` and `events-not-clear-…` are pictures of the app itself.
- **Not built yet** marks what the owner chose but the app does not have. Everything else is built.
- What the real Google does, and how the app talks to it, is in [google.md](google.md).
- Sizes are in pt, and the pictures have 2 pixels for 1 pt. Names such as `LINK` are colors in `theme.blood`. Colors, sizes and spacing were measured in the pictures. Font sizes are estimates.
- macOS draws the real menus and messages, so those can look a little different from the pictures.

- **Look:** [main ideas](#main-ideas), [event colors](#event-colors), [fixed colors](#fixed-colors), [type and spacing](#type-and-spacing), [words and times](#words-and-times), [icon](#icon)
- **Calendar:** [week and month](#week-and-month), [left panel](#left-panel), [answers and declined events](#answers-and-declined-events), [event details](#event-details), [event form](#event-form), [search](#search)
- **Changes:** [the line at the bottom](#the-line-at-the-bottom), [an event while it waits](#an-event-while-it-waits), [repeated events](#repeated-events), [guests and email](#guests-and-email), [menus, keys and moving](#menus-keys-and-moving), [blocked time](#blocked-time)
- **Around it:** [Settings](#settings), [Dcalendar menu, updates and news](#dcalendar-menu-updates-and-news), [menu bar](#menu-bar), [reminders](#reminders), [closed window](#closed-window), [first start and empty states](#first-start-and-empty-states)
- **Later:** [iPhone](#iphone), [not designed yet](#not-designed-yet)

## Main ideas
1. The schedule is the loudest thing on the screen. Everything else is quiet.
2. Color has a meaning: which calendar, what time it is now, or the main action. No decorative color.
3. Liquid Glass is only for controls that float: toolbar buttons, popovers, sheets, tab bar. Never on the grid or on events.
4. An event is always drawn at its true start and length. A 15-minute event is small, but its click or touch area is larger.
5. Show the result before it is saved. Afterwards offer Undo, not "Are you sure?".
6. Past events fade but stay readable.
7. Hover never opens anything and never moves anything.

## Event colors
**The color comes from Google**, from the event's own color if it has one, otherwise from its calendar. The purple, green and orange in the images are only sample calendars.

The app keeps the hue and sets lightness and color strength (OKLCH), so every Google color fits the design and stays readable:

| Part | Dark: lightness / max chroma | Light: lightness / max chroma |
|---|---|---|
| Bar and dot | 0.72-0.81 / 0.14 | 0.57-0.72 / 0.17 |
| Checkbox of a calendar | like the bar | 0.57-0.60 / 0.17 |
| Join button | 0.79-0.81 / 0.14 | 0.49 / 0.17 |
| Event background | 0.34 / 0.055 | 0.94 / 0.033 |
| Title | 0.94 / 0.05 | 0.37-0.46 / 0.14 |
| Time | 0.84 / 0.07 | 0.43-0.49 / 0.12 |
| Past: bar | 0.57 / 0.10 | 0.71-0.76 / 0.12 |
| Past: background | 0.29 / 0.033 | 0.96 / 0.012 |
| Past: title | 0.83 / 0.04 | 0.46 / 0.06 |

Gray Google colors stay gray. Text on an event has a contrast of at least 4.5:1. `scripts/check` measures this for every Google color, in dark and light.

**Choosing a color** (`events-color-form-dark`, `events-color-menu-light`, pictures of the app): the last row of the form, and "Color" in the right-click menu. Both list "Calendar color" first and then the eleven colors of Google, with the names that Google uses. A new color is a change like any other, with Undo, and a repeated event asks for which dates. With guests it asks nothing and sends nothing, because it is only for the own calendar.

## Fixed colors

| Use | Mac dark | Mac light | iPhone dark | iPhone light |
|---|---|---|---|---|
| Page | | | `#131417` | `#F1F2F5` |
| Grid | `#1D1E22` | `#FFFFFF` | `#212327` | `#FFFFFF` |
| Weekend | `#1A1B1E` | `#FAFAFA` | `#0E0F11` (week) | |
| Lines | `#34353B` | `#E9EAEC` | `#34363A` | `#EBEBEC` |
| Now and today | `#FF6A62` | `#DC352E` | `#CC3F30` | `#D92F25` |
| Main text | `#F3F3F6` | `#1F2026` | use the Mac color | use the Mac color |
| Second text | `#C0C2C9` | `#595C66` | use the Mac color | use the Mac color |
| Hour labels | `#A4A8B2` | `#696C75` | use the Mac color | use the Mac color |

More colors of the Mac app. The light ones were measured in the light designs or chosen to fit them:

| Use | Mac dark | Mac light |
|---|---|---|
| Red text: time now and name of today | `#FF6A62` | `#D8312A` |
| Gray text on a weekend, in the mini month or on a button | `#A4A8B2` | `#595C66` |
| Past weekend in the month | `#1A1B1E` | `#F7F7F8` |
| Floating buttons and the line at the bottom | `#35363D` | `#FCFCFE` with a soft shadow |
| Edge of floating parts, lines in details | `#505159` | `#DEDFE3` |
| Small buttons, circles of guests | `#35363D` | `#E6E8ED` |
| Mouse on a button | `#505159` | `#E2E4E9` |
| Mouse on gray text | `#3C3D44` | `#E2E4E9` |
| Day, Week, Month: back and chosen part | `#2A2B31`, `#505159` | `#F0F0F3`, `#FFFFFF` |
| Open calendar button and its icon | `#35363D`, `#F3F3F6` | `#E5EDFE`, `#155ED7` |
| Panel at the left, its lines, the chosen week | `#2A2B31`, `#34353B`, `#35363D` | `#F0F3F7`, `#DBDFE4`, `#DFE3EB` |
| Event details | `#2A2B31` | `#FBFBFC` |
| Settings: list, page, a card on a page | `#2A2B31`, `#1D1E22`, `#2A2B31` | `#F0F3F7`, `#FFFFFF`, `#F0F0F3` |
| Main button and switch that is on; switch that is off | `#3672E0`, `#505159` | `#225FDB`, `#C9CCD4` |
| Checkbox that is off | `#35363D` | `#C9CCD4` |
| Key labels while Command is held | `#DFDFE9` | `#4B4E58` |
| Links | `#7FB2FF` | `#225FDB` |
| Accepted | `#6FCFA0` | `#26755C` |

- The app is light or dark as the Mac is, unless the owner chooses Light or Dark in Settings.
- Red is only for now and today. Never use it as a button color.

## Type and spacing
- System font (SF Pro). Times use digits of equal width.
- Month title 22, with the month in bold and the year in regular. Day number 24, weekday 14, event title 13 semibold, time and hour labels 12.
- An hour is 52 high. The week is a time grid with seven equal columns. 08:00 to 21:00 is visible without scrolling in a window 1384 wide.

## Words and times
- Names: Day, Week, Month, Today, Join, Create, Undo.
- Free time before the next event: **40 min free**, not "Next in 40 min" as in the first picture. From one hour it is written as "1 h free" or "2 h 30 min free", and with more than 5 hours nothing shows, also no arrow. No place shows 60 minutes or more as a number of minutes.
- Times are as the Mac shows them, or as the owner chooses in Settings: 24-hour with two digits, `09:30`, or 12-hour, `9:30 AM`.
- 12-hour times (`views-12-hours-week-dark`, `views-12-hours-month-dark`, `views-times-by-width`): "9 AM" at the left, "10:20 AM" at the red line, "9:30–10:30 AM", and "11:00 AM–12:00 PM" when the two differ.
- Never cut a time. When space is short: the range, then the start, then no time. In the month a 12-hour time is 58 wide instead of 37, and it goes away when a day is narrower than 150.
- A typed time can have either form: `16:30`, `4:30 PM`, `430p`. In 12-hour time, a start without AM or PM stays in the half of the day that it had, `12:30` is noon, and an end is the next such time after the start. When the event goes over days, the end stays in its half too.

## Icon
![All days, light and dark](../design/icon.png)

- The day number in heavy, narrow digits with one diagonal cut. White on red (`#DC352E`), and coral (`#FF6A62`) on black with dark icons.
- The Dock always shows today's number, also while the app is closed.
- Where no number is possible (Finder, app switcher, iPhone), a circle with the same cut.

## Week and month
Pictures: `01-week`, `05-week-dark`, `02-month`, `07-keyboard-shortcuts`.

- **Event:** tinted, with a color bar at the left. The next event has Join inside it.
- **Top bar:** only search stands at the right. There is no +, although older pictures show one: a new event starts in the calendar itself. The calendars of all accounts stand in the middle when they fit and the left panel is closed. When they don't fit, they are only in the left panel.
- **Time zone and "All-day":** only the words, without the small arrows of older pictures, because those did nothing. An arrow comes back when it does something.
- **Shortcuts:** hold Command to see them. D, W, M for views, T for today, arrows for previous and next, / to search, G for the mini month, Command-J to join, Command-Z to undo, Command-comma for Settings. Keys for one event are under [menus, keys and moving](#menus-keys-and-moving).
- **Week start:** Monday, Sunday or Saturday, as the owner chooses in Settings (`views-sunday-week-dark`, `views-sunday-month-dark`). Saturday and Sunday stay gray wherever they stand.
- **Weekends hidden** (`views-no-weekend-week-dark`, `views-no-weekend-week-light`, `views-no-weekend-month-dark`): day width = (window - 75.5 - panel) / 5. At the right of Friday: "Sat", "Sun" or both in 12, with up to 3 dots of 6 in the calendar colors, when something is hidden there. When the week starts on Sunday or Saturday, a hidden day before Monday has its date: "Sat 2". A narrow column has only the dots. A click shows all seven days until the owner goes to another week. Search and the small month do the same, and Today does it on a Saturday or a Sunday. An event that goes on into the weekend gets an arrow.
- **Week numbers** are off at first. On (`views-week-numbers-dark`): "Week 1" after the year, 13.5 in `HOUR`, and a column of 22 with text of 10.5 in the small month. The number is that of the week's Thursday, for every week start. Off (`views-week-numbers-off-month-dark`): the month has no column at the left and no small arrows, the days get wider, and a click on a day number opens its week.

## Left panel
Pictures: `08-mini-month`, `views-small-months`.

- **Small months:** one at first, not the two of the older picture. The owner can choose none to three. The panel scrolls. Each month keeps the height of six weeks, so the calendars below never jump. They always show seven days. To try, since 2027-01-02.
- There is no + next to "Calendars", although older pictures show one: an account is added in Settings and on the card of the first start.

## Answers and declined events
Pictures: `events-answers`, `events-answers-week-dark`, `events-answers-week-light`, `events-answers-month-dark`, `events-answers-month-light`.

| | Week | Month | Search |
|---|---|---|---|
| You go | as before | as before | as before |
| Maybe | tint, bar in pieces: 6 on, 4 off | dot of 8, left half filled | "Maybe" in the second line |
| Not answered | no tint, 1 wide outline in the bar color | ring of 8, 1.5 wide | bar as an outline, "Not answered" |
| Declined | no box, past bar color, title `HOUR`, medium, struck through, on one line | past dot, title struck through | past bar, struck through, "Declined" |

- The outline, the ring and the half dot use the `check` color of the event. It is the bar color, a little stronger in light mode, so that a thin line stays easy to see. An open event under 15 minutes has a box of 12, or the outline would run through its title. A whole day with Maybe has the bar in pieces at its left end.
- A declined event has no Join and no reminder, is never the next event, and does not count as busy. The free time does not show where it would stand on a declined event. The owner can hide declined events in the week, the month and search. Open and Maybe keep Join.
- Where Blood cannot strike text through, draw a 1 high rect as wide as the measured title.

## Event details
Pictures: `03-event-details`, `events-invitation-dark`, `events-invitation-light`, `events-details-icons-dark`, `events-details-edit-dark`.

- A popover that points to its event.
- **Edit** is only the pencil, 24 round, like the three dots and the X next to it. **Copy link** is only the copy icon, 26 round, the same button as Copy sign-in link. After a click it is a check mark for a moment. Older pictures still show words. Both keep a spoken name for VoiceOver: "Edit", "Copy link" and "Copied".
- **Answer:** Yes, Maybe, No below the calendar, 30 high. A click answers at once. A note is written first and goes with the answer to the organizer. An answer changes only the own answer. When the time changed since the owner saw it, no answer goes out and the new time shows.
- **Names of guests:** the name in your own contacts wins, then the one in your company's directory. Only these show alone. The mouse on such a name shows the address in its place. A name that somebody else wrote, in the event or in an email, always has its address below it in small text. Without a name, the address shows. A long address is never cut; under the mouse it shows its end.
- **Links** (`events-menus-and-links`): a web address in the notes stands on its own line and opens in the browser, only http and https. A long one is shortened in the middle, never in the name of its site, and without "https://". The place opens a map: Google Maps, or Apple Maps when Settings > Events says so.
- **An event that somebody else made,** in a calendar where you may change events, changes like your own: whatever Google allows, the app allows. Only a delete asks first, in the line at the bottom, and names who made it and the calendar: "Delete “Team lunch”? Nora made it, in “Team”." It is the same question as for guests or for a repeated event, never a second one. Without those, the buttons are Delete and Cancel. Return never deletes such an event, also not one date of a repeated one. "Move to" is **not built yet** for it. Pictures of the app: `events-question-delete-theirs-dark`, `events-question-delete-theirs-light`.
- **Birthdays and events from Gmail** show a small form with only what Google allows (`events-edit-mail-light`, `events-edit-birthday-dark`, pictures of the app). A birthday: title and reminder, always for all its dates, with only "Change all" or "Delete all". One sentence says where its day changes. An event from Gmail: reminder and busy or free. Both can be deleted, with Undo. They have no handles and cannot be dragged.
- **Details that the app does not know,** such as an attachment, a source or the fields of another app, stay as they are: a change sends only the field that changed. Where the app would have to make a copy, such as "this and all following", it stays closed and says so. A tentative event stays tentative, also after Undo. All dates ask once more before a tentative date gets the status of the others, for a delete with "Delete all", and then there is no Undo. What a copy leaves behind is in [the rules for Copy and Duplicate](#menus-keys-and-moving). Focus time and out of office that let Google decline meetings stay closed, and the line with the lock says why.
- **View-only events** say why, with a lock, at the end: who can change it, that you can only read the calendar, that the event is private, or that Google locked it. When you can change the event in another of your own calendars, the line names that calendar. For everything else it names Google Calendar. An event that can change has no such line.

## Event form
Pictures: `04-quick-create`, `events-form-dark`, `events-form-light`, `events-form-small`, `events-form-lists`, `events-guests-and-call`, `events-guests-accounts-dark`, `events-guests-accounts-light`.

- **Size:** a popover that points to its event, 335 wide, padding 18, at most 560 high. At 1180x480 it is 464 high. Title and buttons stay in place, only the middle scrolls.
- **Small form:** "More options" opens the rest, and "Fewer options" closes it. Edit opens everything when the event has guests, a call, a place, notes or a repeat.
- **Order:** calendar, title, day and times, all day and repeat, guests, call, place, notes, reminder and busy or free, buttons.
- **Rows:** 36 high, guests 30, list rows 28, suggestions 40. Icon 18, then 12. Fields and chips 26 high, radius 7, `CONTROL`. Quiet text on `CONTROL` or `HOVER` is `SOFT`, on `SELECTED` it is `TEXT`.
- **Lists** open inside the form, below their chip. Only one is open. The middle scrolls so that the list and its chip are in view.
- **Days:** an event of a day or longer has a row "Ends Fri, Jan 8". An end at 00:00 belongs to the day that starts then. A new start does not move the chosen last day. All day keeps every day, in both directions. In 12-hour time the calendar icon goes away, so that the day and both times fit.
- **Repeat:** seven choices, and "Until", with no end as the first choice. Other repeats from Google are shown in words and cannot be changed here. "Every weekday" is not there on a Saturday or Sunday. On the 29th to 31st, a monthly repeat says "Months without a 31st are skipped.", and a yearly one on February 29 says the same of years. Another repeat for an event that repeats already: see [repeated events](#repeated-events).
- **Guests:** at most 5 suggestions by name and address. Up, Down, Return. People from the account of the chosen calendar come first, and only a full address that matches stands above them. People known only from another account come after, in paler and thinner text and without the gray circle, so that you see the difference at a glance. Under the mouse or the keys such a line is as sharp as the others, and VoiceOver says which account it is from. More than 6 guests become one line with the count, the answers and "Show all".
- **Google Meet:** when the link is not there yet, "No call yet" with Try again. Removing shows a line through it, with Keep, until Save. Calls of other services stay, and only Google Calendar can remove them.
- **Notes** grow from 1 to 6 lines, then they scroll. Return makes a new line there, Command-Return saves. With guests, Command-Return does nothing.
- **Reminder:** No reminder, at the start, 5, 10 and 30 minutes, 1 hour, 1 day. A new event shows the usual reminder of its calendar. For whole days: the day before at 17:00 or 09:00, or 7 days before. The choice of a time does not go along to whole days.
- **Buttons:** Create or Save without guests. With guests, "Send to 4 guests" for a new event, and No email next to it for a change; then "Fewer options" goes away to make room. "Send to 5 people" when a removed guest also gets an email. The owner is never counted. When only the own reminder changed, the button says Save and guests get nothing. A repeated event has "Save…", and the line at the bottom asks the rest.
- **Typed text is never lost without a way back.** Escape, the X and a click outside close the form at once, without a question. When something was typed, the line at the bottom says "Your text for … is not saved." with Open and Discard. Discard has Undo for 10 seconds, also with Command-Z. An event with guests is no exception: nothing is sent without Send anyway.
- **After a change in Google** the form says "There it is now on Fri, Jan 8, 14:00–15:00.", with "Use that one" and "Save mine". "Use that one" throws the typed text away, with Undo.

## Search
- A panel below the search button, 400 wide, in the style of the event details. The button or `/` opens it; Escape, the X or a click outside closes it.
- Coming events stand first, the nearest on top, then past ones, the newest on top. A repeated event shows only its nearest date in each part, and its nearest declined date next to it.
- Up and Down choose, Return or a click jumps to the event in the open week or month and opens its details.

## The line at the bottom
Pictures: `events-questions`, `events-question-dark`, `events-question-light`, `events-question-delete-dark`, `events-question-delete-light`, `events-question-guests-dark`, `events-question-guests-light`, `events-question-small`, `events-problems`.

- **Without guests and without a repeat** a change is saved at once, with Undo.
- **It asks** about every change to a repeated event: move, change the length, save, delete, and answer an invitation. It also asks when an event with guests is moved, changed in length or deleted.
- **Words:** it names the event and the new time, with the color of the calendar in front, because the event can be far away or in another week. A long title is shortened, never the buttons.
- **Buttons:**
  - Repeated, no guests: Only this one, All, Cancel. Return means Only this one, but only after one second, and only when the key was released since the question came. When a repeated event is deleted or changed, "This and all following" stands between the two.
  - Guests, once: No email, Send to 4 guests, Cancel.
  - Repeated and with guests: a choice of Only this one or All, with Only this one chosen, and then the same three buttons. That is one click for this one, two for all.
  - Return never sends and never means No email. Both need a click.
- **Until the answer** the line stays, without a time limit, and nothing is saved or sent. A click elsewhere is not an answer: the owner can look at events and other weeks. Other news waits, and Restart for an update hides. Another change cannot start: the line gets a 2 wide edge in `LINK` for one second.
- **Cancel:** Escape closes an open panel first, then it cancels the question. Cancel and Escape put everything back. After Save in the form, the form opens again with its text. Quitting the app cancels the question. When the event changes in Google while the question is open, the question goes away and the line says so.
- **After a problem** the line has one button:
  - "Try again" when there was no connection, or Google asked to wait: nothing was saved, so it starts the change anew from what the owner saw. With guests, a failed Send asks again, because every email needs its own click. A change to more than one date of a repeated event asks again which dates. After a new time zone there is no Try again, because the same hour is another moment.
  - "Show" when the event changed in Google: it opens the newest version.
  - A "no" from Google, such as a missing right, has no button.
- **Sizes:** 40 high, or 54 with a second line of 12 in `TEXT_2`. Buttons 28 high, Send 30. 8 between the buttons, and Cancel has no background. The widest question, with "This and all following", fits at 1180.

## An event while it waits
Pictures: `06-move-event`, `events-length-dark`, `events-not-clear-move-dark`, `events-not-clear-delete-dark`.

- **While moving** it snaps to 15 minutes and shows the new time. The old place stays visible as an outline.
- **Until the answer** the old place is a dashed outline, and the new place has the tint, a dashed edge and "not saved". With guests the old event stays as it is, because it still counts, and the new place says "not sent". A new length shows the old end as a dashed line. An event to delete keeps its place as a dashed outline with the title struck through, and its time says "not deleted". The time is not struck through, because it still counts. An invitation has a blue edge around the chosen answer.
- Title, time and edge keep the color of the calendar and there is no bar, so it never looks like a declined event, which is gray, has a bar and no edge. When the words do not fit, they go and the time stays.
- **Not clear,** after a lost answer from Google, while the line says "It is not clear if…": the same look, with "not clear" after the time, because "not saved" or "not deleted" could be wrong. A move, a new or changed event has the tint and a dashed edge, a deleted one is the dashed outline with the title struck through. So the event looks neither saved nor gone. During a normal save it does not show.

## Repeated events
- **This and all following:** from the first date it is the same as All. After a change from a later date, dates that had an own time, title or place keep it, without a warning. Its Undo brings back every date, also the ones that were changed or deleted alone. Undo goes on only while the series is as Google answered after the cut. A date that somebody changed in the meantime stays as it is, and the line says it. Where it is not possible the line says so: with guests, from a date that was moved alone, for more than 20 later dates that were changed alone, or for a rule that the app does not know.
- **Cut off** (`--sample question-cut`): when the app was closed or lost Google in the middle of a change of this and all following, the dates can be there twice. At the next start the line says "“Weekly planning” is there twice from Tue, Jan 5 on, because its change was cut off." with Finish and Undo. After an Undo that was cut off only Finish shows, because the app never ends the old series a second time. It waits without a time limit, and the app never decides alone. When one of the two changed in Google since then, only the button that is still safe shows, or none, and the line says where to look.
- **Dates changed alone:** when All would take away something that dates have of their own (time, length, title, place, notes, color, reminder, busy or free, answer), the line asks once more: "Change all dates of “Team lunch”?", below it "2 dates were changed alone and will lose that. Undo is not possible.", with Change all and Cancel. Return does nothing there. After Change all the app reads the dates again, and asks again when they differ. A new call for all dates replaces the own call of a date, so the line asks first there too.
- **All is refused** when the app cannot say exactly what comes out: other guests at some dates, a date that Google locks, a new time from a date with its own time or length, a date that would land where one was deleted or changed alone, every two weeks over the start of the week, a monthly or yearly event to another day, or two time zones in one event. The line then names Google Calendar. New guests for all dates are also refused when a guest answered only some of the dates.
- **Another repeat** always changes all dates, also the past ones. So the line has only "Change all" and Cancel, and Return does nothing. "Does not repeat" is not there, because all other dates would go away: choose an end instead. Only Google Calendar can change the repeat when a date was changed or deleted alone, when a guest answered only some dates, or when the event's own time zone has another day at that time.

## Guests and email
- **Nothing is saved or sent** until the owner clicks "Send to 4 guests" or "No email". Until then the old time still counts.
- **A new event with guests has only Send and Cancel, no No email.** The owner decided this on 2027-01-01, because Google warns that events made without an email can be lost for some guests.
- **No email** is there when an event that already exists changes: time, place, text, guests, or delete. One short sentence says what can still happen. For a change: "Without an email, the change can still show up in their calendars." For a new guest: "Without an email, Jo may never see the event." For delete: "Without an email, it can just disappear from their calendars."
- **Undo:** after Send there is none, and the line says what was sent. After No email there is Undo, also without an email. Undo never sends.
- **Never send twice.** When the connection breaks during Send, the app looks at Google first. Check again only looks, also for all dates.
- **When the guests changed in Google before a Send,** nothing goes out. The line names the guests of now and asks again. When dates lose something of their own, it also asks for Send once more.
- **An answer** to an invitation always goes to the organizer.

## Menus, keys and moving
Pictures: `events-menu-dark`, `events-menu-light`, `events-menus-and-links`.

- **Right-click menu:** 224 wide, rows 28, radius 10, padding 4, `CONTROL` in dark and `POPOVER` in light. It stays 8 inside the window. Arrows, Return and Escape work. The right arrow opens the list of "Move to" and the left arrow closes it. A list that is higher than the window scrolls, and follows the keys.
- What is not possible is not in it, with one exception: for your own event with guests, or a repeated one, a quiet line says that it can't move.
- "Answer" on an invitation opens Yes, Maybe and No next to it. An answer from there never sends a note that is still being written.
- **Keys** for the event with open details: E, Command-C, Command-D, Backspace or Delete. Command-V pastes into the week, also while details are open. Command-D and Command-V wait while a note to the organizer is open.
- **Backspace or Delete** on the open event is the same as Delete in its menus, with the same questions and the same Undo. The sign ⌫ stands next to Delete there, and in the list of shortcuts in Settings. It never answers a question, and after a delete no other event is selected, so holding the key deletes only one. In a field it only deletes letters, and while you choose a calendar for blocked time it does nothing. When the event can't be deleted, the line at the bottom says why, and the details stay open.
- **Copy and Duplicate** (`--sample details-more`) are there for every event, also one that you can only read: in the right-click menu and in the menu with the three dots, with the same words and keys. The original stays as it is, and nobody gets an email.
  - **What goes along:** title, time, place, notes with formatting, color, reminder, busy or free, and private. An event without a title or without a length is copied as it is.
  - **What stays behind:** guests, answers, the call, the room, attachments, the repeat, the link of blocked time, and what other apps saved in the event. The line names what you would miss: "Created “Planning”. Without the guests and the call."
  - **Where:** the same calendar. When you cannot change that one, or it is hidden, the copy goes to the calendar for new events.
- **Another calendar of the same account:** at once, with Undo. With guests it is not possible.
- **A calendar of another account** (`--sample menu-move-over`): the list of "Move to" shows these calendars too, each account under its address. A new event comes first, and only then the old one is deleted, in exactly the version that you saw. So it can be there twice for a moment, but never gone. When the second step fails, both stay and the line says so. Undo brings the old one back first, with its old link.
  - **Proof:** just before the delete, and before every further try, the app reads both again. It deletes only when the new one is there, says the same as the old one, and has its new link.
  - **What goes along:** time and time zone, place, notes with formatting, color, reminders, busy or free, and private. The usual reminder of the old calendar goes along as an own one, when the new calendar has another.
  - **It asks before** (`--sample question-over`) only when something would be lost: "It gets a new Google Meet link. The old link stops.", "It loses its Google Meet link.", "It loses the link to its call." or "It loses its room.", with Move and Cancel. Return does nothing there.
  - **Cut off** (`--sample question-cut-move`): when the app was closed in the middle, the line says at the next start "“Demo” is in both Work and Studio, because its move was cut off." with Finish and Undo, as for [this and all following](#repeated-events). Finish leaves it only in the new calendar, and Undo only in the old one.
  - Events with guests, repeated events and events with blocked time stay.

## Blocked time
Pictures: `events-block-dark`, `events-blocked-dark`, `events-blocked-light`, `events-block-repeated-light`, `events-blocked-repeated-dark`.

- **The block** is an own private event called "Busy", without place, notes, guests or reminder. The app writes nothing about it into the event, so nobody who can see the event learns where else its owner has a calendar.
- **Look:** the week shows one event with two bars, 3 wide and 2 apart. When the private calendar is hidden, the block shows as "Busy", and its details say where it can change.
- **Menus:** "Block time in…" is in the menu with the three dots and in the right-click menu. There, "Remove the block in Work" takes it away.
- **Changes:** move, length and delete go to both, with one Undo. The private event always goes first, also in Undo, so that it never depends on the block. Only Remove takes the block away first.
- **Words:** every line names the private event and says what happened to both, such as "“Dentist” is changed, but not its blocked time." When the block has another time, the line says that it did not change, and the details say so too. When the block is not loaded, the app does not know it and says nothing, but it never makes a second one.
- **After a problem:** when a block did not follow its event, Try again sends only the block, and Command-Z takes the event back, also while its details are open.
- **Another time:** the details say "Now 17:00–18:00 there, changed in Google." with Match, which moves only the block, with Undo.
- **An event that you can only read,** such as an invitation: the same menus and the same look. The app never writes to such an event, so only the block knows about the two. When the organizer moves the event, nothing happens by itself: both show, and the details say "Still 12:00–13:00 there." with Match. When you decline it, the block stays "Busy", its details say why, and you can delete it like any event. When the event is not in the loaded calendars, the details of the block say only that. Just before it makes a block, the app asks Google for an older one, and then makes no second.
- **An event of somebody else** in a shared calendar: a block that somebody else made for it never changes along, and the line says so.
- **A block of Notion Calendar** (`--sample blocked-notion`) has the same look: one event with two bars. The app knows it by the text in its notes. It must have exactly the same start and end as one other event of yours or an invitation, in another calendar, and be called "Busy" or like that event. When two events fit, also one of somebody else in a calendar where you may write, or when the one that fits is hidden, the block stays alone.
  - **Only a look:** the app never changes the block, because Notion Calendar may do that itself. After every change that parts the two, such as a move, a delete or another title, the line says "Its Notion Calendar block in Work did not change." or "… is still there.", and the block shows again. When it gets the new time, both join again.
  - **Details:** "Blocks time in Work", "By Notion Calendar. It stays as it is." and Show, which opens the block. Each block has its own row. While a block is open it stands next to its event.
  - "Block time in…" makes no second block where Notion Calendar already has one.
- **A repeated event** (`--sample question-block`, `--sample blocked-repeat`): after "Block in Work" the line asks "Block the time of “Team lunch” in Work?" with Only this one, This and all following, All and Cancel. Return means Only this one. The last two make one repeated block, and the details then say "On all dates. Others see “Busy”."
  - **It follows:** a change to one date, to this and all following, or to all dates takes the block along, also the blocks of single dates, with one Undo. When this and all following makes a second event of the later dates, they get their own block. Remove takes it away on all dates.
  - **Words:** "“Team lunch” blocks time in Work on all dates." or "… from Thu, Jan 7 on." When the block could not follow: "“Team lunch” is changed on all dates. Its blocked time in Work is still as before.", with Try again.
  - **Changed somewhere else,** such as on the phone: both times show, and one Match makes all dates of the block right. It has no Undo, because the event decides. When only the date of the event is gone, the details of its "Busy" say "“Team lunch” is not there on this date.", also with Match.
  - **Cut off:** when the app was closed before the block could follow, the next start says "A change was cut off. The blocked time of “Team lunch” in Work may not fit.", with Match. The same line comes back after a block could not follow, until Match or the next change of this event makes it right. Only after a split or a delete, other changes of the event wait for that Match: "The blocked time of another change may not fit. Match that first."
  - **Time zone:** a repeated block has the time zone of its event, because Google needs it. So others can find out the zone, but nothing else. A single block has none.

## Settings
Pictures: `settings-view-dark`, `settings-view-light`, `settings-account-dark`, `settings-account-light`, `settings-general-dark`, `settings-events-dark`, `settings-reminders-dark`, `settings-shortcuts-dark`, `settings-menu-dark`, `settings-mouse-dark`, `settings-small-dark`, `settings-sign-in-again-dark`, `settings-no-account-dark`.

- **Open and close:** Command-comma or "Settings…" in the Dcalendar menu opens it, on Calendar view. Escape, the X or a click outside closes it. It shows only pages and lines that work.
- **Panel:** 760 wide, `min(480, window height - 90)` high, radius 16, in the middle, but at least 74 above the bottom, so the line with Undo stays free. At 1180x480 it is 390 high and starts at 16. Same size on every page.
- **List:** 232 wide, padding 18 top and 10 sides, rows 30, 2 apart, radius 8. Icon 16, then 10, text 13.5 medium. "Settings" 17 semibold. In a low window: 14 at the top, 6 below "Settings", 10 above "Calendar accounts". The Google sign has four colors.
- **Page:** padding 18 top and 28 sides, title 20 semibold, rows 42 high, 62 with a second line, 36 for shortcuts. A 1 wide line between rows, 16 between groups.
- **Parts:** switch 34x20 with a knob of 16. Menu button 28 high, radius 8. Parts 28 high, as Day, Week, Month. Open menu: radius 10, rows 28, 4 below its button. Calendar rows 34, checkbox 16.
- **Colors:** list `SIDE`, chosen row `SIDE_WEEK`, page `GRID`, lines `LINE`, menu button `CONTROL`, row under the mouse `TRACK`, open menu `POPOVER` with `EDGE`.
- **Use:** a click anywhere on a switch row changes it and saves at once. An open menu lies above the panel: Up, Down and Return choose, Escape or a click next to it closes only the menu. Only the calendars scroll, and long names end in "…". Time examples are always 14:30 and 2:30 PM.
- A chosen calendar for new events that is hidden or gone counts as "Last used".
- Show reminders is off until the owner turns it on, also when a picture shows it on.
- **Page of an account:** Remove, a checkbox per calendar, and "Loading…" or what is wrong, but not how many calendars there are. Remove works at once and offers Undo in the line at the bottom, also while another page is open. Until Undo ends, the page of the removed account stays without buttons, so that a second click changes nothing.
- **Signed out:** a sign in the list and "Sign in again" on the page, not in red. The same card says "Sign in again to see names of guests".
- **Without an account** it opens on the page with the words and the button of the first start. They stand nowhere else: the list then has no accounts and no "Add calendar account".
- **After Cancel of a sign-in,** the line at the bottom offers one without the names of guests, in case Google blocked it.

## Dcalendar menu, updates and news
Pictures: `09-whats-new`, `10-whats-new-dark`.

- **Dcalendar menu:** About, Check for Updates…, Settings…, Services, Hide, Hide Others, Show All, Quit, with lines between them as in other Mac apps.
- **Check for Updates** answers in the line at the bottom: the new version with Restart, or for a few seconds that this one is the newest. A version that did not start or is damaged is not offered by itself. A look by hand judges it again, and says "Dcalendar 0.10.0 is there, but it does not work on this Mac. You keep 0.9.0." when it is refused again. After a failed update the line says why until OK, a look by hand that offers the version again, or another version. Every other message goes first.
- **What’s new** is a panel in the middle of the window over a dark layer, 480 wide. The first line of the newest version is the title. When that version has a line with a picture, that line is the title, with the picture above it. The other lines are smaller, and older versions stand below, the newest on top. A long list scrolls, and a small window leaves out the picture.
- It opens once after an update that brings something the owner can notice, with the news of every version since the old one. It waits until no line at the bottom has something to say, nothing is being saved, and no other panel is open. OK, Escape or a click outside closes it. A click on the version at the bottom of Settings opens it again, with all versions.

## Menu bar
Pictures: `menu-bar-dark`, `menu-bar-light`, `menu-bar-menu-dark`, `menu-bar-menus`.

- A calendar with today's number. From one hour before, the title and the minutes. For a call it becomes a camera from five minutes before. "now" for the first five minutes. A title is cut after 24 characters. Two events at the same time: "Product sync +1 in 12 min". The one with a call is named.
- There is no Join button in the menu bar: **Join is the first line of its menu.** Then the rest of today, or the next day with events when today is over, then Open Dcalendar, Settings and Quit. It shows at most 8 events, then "3 more…".
- The menu never says "Nothing more today" from old events. It then says "Nothing as of 09:12", and below it "No connection. Times from 09:12", or "Google signed you out. Times from 09:12" with "Sign in to …".

## Reminders
Pictures: `reminders`, `reminders-question-dark`, `reminders-question-after`.

- The title, then a line with the time, then one with the place, or else the name of the call service. Join is the only button, and there is no Snooze. Several at once make one sound.
- The time has the day in front when it is not today: "11:00–12:00", "Tomorrow, 09:30–10:30", "Friday, all day", "Wednesday, January 20, all day" from a week away, and "Started at 11:00, until 12:00" after sleep.
- After sleep, an event with a call still reminds until it ends, others until 10 minutes after the start.
- "Get a reminder before your events?" comes once, after What’s new is closed. Only after Turn on does macOS ask.

## Closed window
Picture: `closed-window`.

- Closing the window does not end the app. A click on the Dock icon, "Open Dcalendar" in the menu bar or a reminder opens it again, on today. Quit ends the app. A start at login opens no window.
- A change that is being saved goes on without the window. When it fails, or the browser does not open a call, the window comes back and says so.

## First start and empty states
Pictures: `start-dark`, `start-light`, `start-waiting-dark`, `start-failed-dark`, `empty-week-dark`, `empty-hidden-calendars-dark`, `empty-offline-dark`, `empty-not-loaded-dark`, `empty-signed-out-dark`.

- **First start,** only when there is no account: a card 400 wide, radius 16, `POPOVER`, title 20, text 14, button 32 high in the blue of the main buttons (`ACTION`, text `ON_ACTION`). Next to the button only the copy icon, the same as next to "Add calendar account" in Settings: it copies the sign-in link and then shows a check mark. After Cancel it says "Sign-in stopped", and offers "Sign in without names" as a link 12 below the button.
- **Outside Applications** (`--sample install`, `install-open`, `install-drag`): the app works only from Applications. Anywhere else, such as in the disk image, it shows the card of the first start over an empty week with the dark layer of Settings, and nothing else answers. "Move Dcalendar to Applications" has one button, "Move and open". When an app is there already, the card says so, and its button only opens that one: nothing is ever replaced. When the move does not work, the card has only the words "Drag Dcalendar to Applications, then open it there." Sample events show only with `--sample`.
- **No Google client:** only in an app without the client of the releases, or with a damaged `google-client.json`. The card of the first start says "Dcalendar needs your Google file", with Choose file… and no copy icon. The file can also be dropped anywhere on the window. A right file continues the sign-in by itself, and a wrong one changes only the text. With accounts, the line at the bottom says the same. Picture: `.build/dcalendar --sample start-no-file`.
- **Empty week:** one line of 13 in the all-day row, only when everything is loaded. "Next: …" uses weeks that are already loaded. The date is written as in the details: "Tuesday, February 9". Hidden calendars use the same place, with Show all.
- **Old events:** the line says from when they are, with the time of the last good load: "from 09:12", "from yesterday, 09:12" or "from Monday, January 4, 09:12".

## iPhone
**Not built yet.** Pictures in `design/iphone/`: `01-main`, `02-main-dark`, `03-week`, `04-month`, `05-event-details`, `06-quick-create`, `07-move-event`, `08-lock-screen`, `09-busy-week`.

Main ideas, colors, words, and the rules for saving, guests and email are the same as on the Mac. Different on purpose:

- **Week:** one row per day, with a small time scale. The hour scale may use `9`.
- **Events:** the next one has a solid color, with a Join bar near the thumb. Events are tinted, without a bar in Day.
- **Details and create:** a bottom sheet. The Create button has the color of the chosen calendar. On the Mac it is blue.
- **Type:** month title 26 (24 for the longest month names), event title 16 semibold, hour labels 12. An hour is 60 high. Touch targets are at least 44.

## Not designed yet
Ask the owner before inventing these: Mac Day view, and "This and all following" beyond its place in the line at the bottom.

The app draws events that overlap next to each other. This was never designed on its own.
