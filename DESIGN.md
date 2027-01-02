# Design rules

Taken from the two chosen designs. Colors, sizes and spacing were measured in the images. Font sizes are estimates, to confirm in the real app.

- **Mac:** `design/mac/`
- **iPhone:** `design/iphone/`

The image decides how a screen looks. This page decides what both apps share. If they disagree, this page wins.

## 1. Main ideas
1. The schedule is the loudest thing on the screen. Everything else is quiet.
2. Color has a meaning: which calendar, what time it is now, or the main action. No decorative color.
3. Liquid Glass is only for controls that float: toolbar buttons, popovers, sheets, tab bar. Never on the grid or on events.
4. An event is always drawn at its true start and length. A 15-minute event is small, but its click or touch area is larger.
5. Show the result before it is saved. Afterwards offer Undo, not "Are you sure?".
6. Past events fade but stay readable.

## 2. Event colors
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

## 3. Fixed colors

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

The app is light or dark as the Mac is, unless the owner chooses Light or Dark in Settings.

Red is only for now and today. Never use it as a button color.

## 4. Type and spacing
- System font (SF Pro). Times use digits of equal width.
- **Mac:** month title 22, day number 24, weekday 14, event title 13 semibold, time and hour labels 12.
- **iPhone:** month title 26 (24 for the longest month names), event title 16 semibold, hour labels 12.
- **Hour height:** 52 pt on Mac, 60 pt on iPhone.
- **Mac week:** seven equal columns. 08:00 to 21:00 is visible without scrolling in a 1384 pt wide window.
- Touch targets on iPhone are at least 44 pt.

## 5. Words and formats, the same in both apps
- The week starts on Monday, Sunday or Saturday, as the owner chooses in Settings. Times are as the Mac shows them, or as the owner chooses in Settings: 24-hour with two digits, `09:30`, or 12-hour, `9:30 AM`. See section 10.
- A time that is typed can have either form: `16:30`, `4:30 PM`, `430p`. In 12-hour time, a start without AM or PM stays in the half of the day that it had, `12:30` is noon, and an end is the next such time after the start. When the event goes over days, the end stays in its half too. The form leaves out the calendar icon in 12-hour time, so that the day and both times fit. The iPhone hour scale may use `9`.
- Free time before the next event: **40 min free**. The Mac image says "Next in 40 min", so this is a change. From one hour it is written as "1 h free" or "2 h 30 min free", and with more than 5 hours nothing shows, also no arrow. No place shows 60 minutes or more as a number of minutes.
- Names: Day, Week, Month, Today, Join, Create, Undo.
- Month title: month in bold, year in regular.

## 6. Behavior
- **Move:** snaps to 15 minutes and shows the new time while moving. The old place stays visible as an outline.
- **Event without guests:** saved at once, with Undo.
- **Event with guests:** nothing is saved or sent until "Send to 4 guests" or "No email" is pressed. Until then the old time still counts. A new event has only Send. See section 10.
- **Details and create:** a popover that points to its event on Mac, a bottom sheet on iPhone.
- **Guests:** the name in your own contacts wins, then the one in your company's directory. Only these show alone. The mouse on such a name shows the address in its place. A name that somebody else wrote, in the event or in an email, always has its address below it in small text. Without a name, the address shows. A long address is never cut; under the mouse it shows its end.
- **Shortcuts (Mac):** hold Command to see them. D, W, M for views, T for today, arrows for previous and next, / to search, G for the mini month, Command-J to join, Command-Z to undo, Command-comma for settings.
- **Hover** never opens anything and never moves anything.
- **Left panel (Mac):** one month, not the two in `design/mac/08-mini-month.png`, unless the owner chooses none, two or three. Each month keeps the height of six weeks, so the calendars below never jump. There is no + next to "Calendars", although older pictures show one: an account is added in Settings and on the card of the first start. To try, since 2027-01-02.
- **Time zone and "All-day" (Mac):** only the words. The small arrows in older pictures are gone, because they did nothing. An arrow comes back when it does something.
- **Declined events (Mac):** they look as in section 10. The owner can hide them in the week, the month and search. The free time does not show where it would stand on a declined event.
- **Week numbers (Mac):** off at first. The month then has no column at the left, also not the small arrows, and a click on the number of a day opens its week. See section 10.
- **Top bar (Mac):** only search stands at the right. The + in the images is gone: a new event starts in the calendar itself. The calendars of all accounts stand in the middle when they fit and the left panel is closed. When they don't fit, they are only in the left panel.
- **Dcalendar menu (Mac):** About, Check for Updates…, Settings…, Services, Hide, Hide Others, Show All, Quit, with lines between them as in other Mac apps. Check for Updates answers in the line at the bottom: the new version with Restart, or for a few seconds that this one is the newest. A version that did not start or is damaged is not offered by itself. A look by hand judges it again, and says "Dcalendar 0.10.0 is there, but it does not work on this Mac. You keep 0.9.0." when it is refused again. After a failed update the line says why until OK, a look by hand that offers the version again, or another version. Every other message goes first.
- **Search (Mac):** a panel below the search button, 400 pt wide, in the style of the event details. The button or `/` opens it; Escape, the X or a click outside closes it. Coming events stand first, the nearest on top, then past ones, the newest on top. A repeated event shows only its nearest date in each part, and its nearest declined date next to it. Up and Down choose, Return or a click jumps to the event in the open week or month and opens its details.
- **What’s new (Mac):** a panel in the middle of the window over a dark layer, 480 pt wide, as in `design/mac/09-whats-new.png`. The first line of the newest version is the title. When that version has a line with a picture, that line is the title, with the picture above it. The other lines are smaller, and older versions stand below, the newest on top. A long list scrolls, and a small window leaves out the picture. It opens once after an update that brings something the owner can notice, with the news of every version since the old one. It waits until no line at the bottom has something to say, nothing is being saved, and no other panel is open. OK, Escape or a click outside closes it. A click on the version at the bottom of Settings opens it again, with all versions.
- **Settings (Mac):** the panel in section 10, opened by Command-comma or by "Settings…" in the Dcalendar menu at the top of the screen. Escape, the X or a click outside closes it. It shows only pages and lines that work. An open menu lies above the panel: Up, Down and Return choose, Escape or a click next to it closes only the menu. A chosen calendar for new events that is hidden or gone counts as "Last used". The page of an account has Remove and a checkbox per calendar, and says "Loading…" or what is wrong, but not how many calendars there are. Without an account, the words and the button of the first start stand on the page, and nowhere else: the list then has no accounts and no "Add calendar account". The same card as for a signed-out account says "Sign in again to see names of guests". Remove works at once and offers Undo in the line at the bottom, also while another page is open. Until Undo ends, the page of the removed account stays without buttons, so that a second click changes nothing. After Cancel of a sign-in, that line offers one without the names of guests, in case Google blocked it.
- **Closed window (Mac):** closing the window does not end the app. A click on the Dock icon, "Open Dcalendar" in the menu bar or a reminder opens it again, on today. Quit ends the app. A start at login opens no window. A change that is being saved goes on without the window. When it fails, or the browser does not open a call, the window comes back and says so.
- **Reminders (Mac)** and **menu bar (Mac):** see section 10. The words:
  - The first line of a reminder is the time, with the day in front when it is not today: "11:00–12:00", "Tomorrow, 09:30–10:30", "Friday, all day", "Wednesday, January 20, all day" from a week away, and "Started at 11:00, until 12:00" after sleep. The second line is the place, or else the name of the call service. Several at once make one sound.
  - Two events at the same time: "Product sync +1 in 12 min". The one with a call is named.
  - The menu never says "Nothing more today" from old events. It then says "Nothing as of 09:12", and below it "No connection. Times from 09:12", or "Google signed you out. Times from 09:12" with "Sign in to …".
  - It shows at most 8 events, then "3 more…".

## 7. Different on purpose
| | Mac | iPhone |
|---|---|---|
| Week | Time grid | One row per day, with a small time scale |
| Next event | Tinted, with Join inside it | Solid color, with a Join bar near the thumb |
| Event shape | Tinted with a color bar at the left | Tinted, without a bar in Day |
| Create button | Blue | Color of the chosen calendar |

## 8. Icon
![All days, light and dark](design/icon.png)

- The day number in heavy, narrow digits with one diagonal cut. White on red (`#DC352E`), and coral (`#FF6A62`) on black with dark icons.
- The Dock always shows today's number, also while the app is closed.
- Where no number is possible (Finder, app switcher, iPhone), a circle with the same cut.

## 9. Not designed yet
Ask the owner before inventing these: Mac Day view, and "This and all following" for repeated events beyond its place in the line at the bottom.

The app draws events that overlap next to each other. This was never designed on its own.

## 10. Accepted designs for the Mac
The owner accepted these pictures on 2027-01-01. They are all built, except two things: "Move to" a calendar of another account, and "This and all following" for a change. Where this section and an older one disagree, this section wins. All sizes are in pt, and the pictures have 2 pixels for 1 pt. Colors are names from `theme.blood`. macOS draws the real menus and messages, so those can look a little different from the pictures.

### Questions and news in the line at the bottom
Pictures in `design/mac/`: `events-questions`, `events-question-dark`, `events-question-light`, `events-question-delete-dark`, `events-question-delete-light`, `events-question-guests-dark`, `events-question-guests-light`, `events-question-small`, `events-problems`.

- The line asks every question about a repeated event: move, change the length, save, delete, and answer an invitation. It also asks when an event with guests is moved, changed in length or deleted.
- It names the event and the new time, with the color of the calendar in front, because the event can be far away or in another week. A long title is shortened, never the buttons.
- **Repeated, no guests:** the buttons are the answers: Only this one, All, Cancel. Return means Only this one. "This and all following" stands between the two when a repeated event is deleted or changed. From the first date it is the same as All. After a change from a later date, dates that had an own time, title or place keep it, without a warning. Its Undo brings back every date, also the ones that were changed or deleted alone. Where it is not possible, for guests, from a date that was moved alone, for more than 20 later dates that were changed alone, or for a rule that the app does not know, the line says so. Undo goes on only while the series is as Google answered after the cut. A date that somebody changed in the meantime stays as it is, and the line says it.
- **Cut off** (`--sample question-cut`): when the app was closed or lost Google in the middle of a change of this and all following, the dates can be there twice. At the next start the line says "“Weekly planning” is there twice from Tue, Jan 5 on, because its change was cut off." with Finish and Undo. After an Undo that was cut off only Finish shows, because the app never ends the old series a second time. It waits without a time limit, and the app never decides alone. When one of the two changed in Google since then, only the button that is still safe shows, or none, and the line says where to look.
- **A move that was cut off** (`--sample question-cut-move`): the same for a move to another account: "“Demo” is in both Work and Studio, because its move was cut off." with Finish and Undo. Finish leaves it only in the new calendar, and Undo only in the old one. Just before the delete the app reads both again, as in every move.
- **Guests, once:** No email, Send to 4 guests, Cancel.
- **Repeated and with guests:** a choice of Only this one or All, with Only this one chosen, and then the same three buttons. That is one click for this one, two for all.
- Return never sends and never means No email. Both need a click.
- **At the event until the answer:** the old place is a dashed outline, and the new place has the tint, a dashed edge and "not saved". With guests the old event stays as it is, because it still counts, and the new place says "not sent". A new length shows the old end as a dashed line. An event to delete keeps its place as a dashed outline with the title struck through, and its time says "not deleted". The time is not struck through, because it still counts. Title, time and edge keep the color of the calendar and there is no bar, so it never looks like a declined event, which is gray, has a bar and no edge. When the words do not fit, they go and the time stays. An invitation has a blue edge around the chosen answer.
- **Not clear** (`events-not-clear-move-dark`, `events-not-clear-delete-dark`, pictures of the app): the same look while the line says "It is not clear if…", after a lost answer from Google: a move, a new or changed event has the tint and a dashed edge, a deleted one is the dashed outline with the title struck through. After the time stands "not clear", because "not saved" or "not deleted" could be wrong. So the event looks neither saved nor gone. During a normal save it does not show.
- **Until the answer** the line stays, without a time limit, and nothing is saved or sent. A click elsewhere is not an answer: the owner can look at events and other weeks. Other news waits. Another change cannot start: the line gets a 2 wide edge in `LINK` for one second.
- Escape closes an open panel first, then it cancels the question. Cancel and Escape put everything back. After Save in the form, the form opens again with its text. Quitting the app cancels the question. Restart for an update hides while a question is open.
- When the event changes in Google while the question is open, the question goes away and the line says so.
- **Sizes:** 40 high, or 54 with a second line of 12 pt in `TEXT_2`. Buttons 28 high, Send 30. 8 between the buttons, and Cancel has no background. The widest question, with "This and all following", fits at 1180.

- **After a problem** the line has one button. "Try again" when there was no connection, or Google asked to wait: nothing was saved, so it starts the change anew from what the owner saw. With guests, a failed Send asks again, because every email needs its own click. A change to more than one date of a repeated event asks again which dates. When a block did not follow its event, Try again sends only the block, and Command-Z takes the event back, also while its details are open. After a new time zone there is no Try again, because the same hour is another moment. "Show" when the event changed in Google: it opens the newest version. A "no" from Google, such as a missing right, has no button.
- **In the form,** after a change in Google: "There it is now on Fri, Jan 8, 14:00–15:00.", "Use that one" and "Save mine". "Use that one" throws the typed text away, with Undo.
- **Dates changed alone:** when All would take away something that dates have of their own (time, length, title, place, notes, color, reminder, busy or free, answer), the line asks once more: "Change all dates of “Team lunch”?", below it "2 dates were changed alone and will lose that. Undo is not possible.", with Change all and Cancel. Return does nothing there. After Change all the app reads the dates again, and asks again when they differ.
- **Return** answers "Only this one" only after one second, and only when the key was released since the question came.
- **All** is refused when the app cannot say exactly what comes out: guests at any date, details that it does not know, a new time from a date with its own time or length, every two weeks over the start of the week, a monthly or yearly event to another day, or two time zones in one event. The line then names Google Calendar.

What the real Google does with All, tried on 2027-01-01:
- A new time resets every date that was changed alone, and **brings back dates that were deleted alone**. Moving all back does not restore them. So the app writes the deleted dates into the same request as `EXDATE`, and then they stay deleted, also after Undo.
- A new title, place or text replaces the own one of a date, and keeps its time and color. A new length keeps them too. Deleted dates stay deleted.
- A deleted series comes back with "confirmed", with the dates that were moved or renamed alone. Dates that were deleted alone come back too, so Undo sends `EXDATE` here as well.
- When a date lands on the same day and hour where one was deleted alone, Google keeps it hidden. The app refuses that move.

### Email to guests
- **No email** is there when an event that already exists changes: time, place, text, guests, or delete. One short sentence says what can still happen. For a change: "Without an email, the change can still show up in their calendars." For a new guest: "Without an email, Jo may never see the event." For delete: "Without an email, it can just disappear from their calendars."
- **A new event with guests has only Send and Cancel, no No email.** The owner decided this on 2027-01-01, because Google warns that events made without an email can be lost for some guests. In the form, the X and Escape are Cancel.
- Send uses `sendUpdates=all` and No email uses `none`. Always set it, because Google's default is `externalOnly`. Answering an invitation is not a change to the guests: its answer always goes to the organizer. It uses `externalOnly`, because Google writes that `all` tells all guests and does not say if an answer is different. An organizer with Google Calendar sees the answer there, without an email. One with another calendar gets Google's email.
- After Send there is no Undo, and the line says what was sent. After No email there is Undo, also without an email.
- When only the own reminder changed, the button says Save and guests get nothing.
- `attendees` is written as a whole list. Read the newest one first, or answers of guests get lost.
- When the connection breaks during Send, look at Google first. Never send twice by itself.

What Google says, read on 2027-01-01:
- `none` means "No notifications are sent." For a new event there is a warning: "significant adverse effects, including events not syncing to external calendars or events being lost altogether for some users" ([insert](https://developers.google.com/workspace/calendar/api/v3/reference/events/insert)). The pages for [patch](https://developers.google.com/workspace/calendar/api/v3/reference/events/patch) and [delete](https://developers.google.com/workspace/calendar/api/v3/reference/events/delete) do not have this warning.
- "Any future changes made by the organizer to the event are propagated to the attendees", such as the time, title and description. Some guests only get an invitation into their calendar after they answer the email ([guide](https://developers.google.com/workspace/calendar/api/concepts/inviting-attendees-to-events)).
- So guests with Google Calendar probably see a change without an email, and guests with another calendar probably never hear of it. Google does not say this in one place.

What the real Google did, tried on 2027-01-01 and 2027-01-02 with a second test account that has Google Calendar:
1. With `none`, the guest sees a new time, a new guest list, a removal and a delete after 1 to 2 seconds. A new event with `none` arrived too, but Google warns about it, so the app never makes one.
2. A guest with another calendar: not tried, because there is no such test account.
3. Undo after No email: the old time comes back for the guest, and a removed guest gets the event back, with the old answer. But **a new time resets the answer of every guest**, and no Undo brings the answers back.
4. Dates of a repeated event that were changed alone: see "What the real Google does with All" above.
5. Deleting all dates with Send takes them out of the calendar of the guest too.

How the app sends:
- `sendUpdates=all` comes only from a click on Send. The click gives the change one permit for exactly the people that the button named, and the request that writes takes it away. `src/write.blood` stops every such request without a permit, before it leaves the Mac. A change to an event with guests that nobody decided about is never written, whatever part of the app starts it. Undo never sends.
- Answers of guests give an event new versions all the time. So the app keeps the whole event as Google sent it, and goes on when nothing differs except these answers, `etag` and `updated`.
- A new guest list is made from the newest one at Google, with only the changes of the owner. So answers, optional guests and rooms stay.
- After a lost answer, Check again only looks at Google. It never sends, also for all dates.
- When the guests changed in Google before a Send, nothing goes out. The line names the guests of now and asks again. When dates lose something of their own, it also asks for Send once more.
- New guests for all dates are refused when a guest answered only some of the dates. Nobody knows yet what Google does with these answers: a trial needs a third test account.
- All dates of a repeated event can change only when every date has the same guests.
- The owner is a guest of an own new event only in the main calendar. In another calendar Google would make a second copy.

### Event form
Pictures: `events-form-dark`, `events-form-light`, `events-form-small`, `events-form-lists`, `events-guests-and-call`.

- 335 wide, padding 18, at most 560 high. The small form stays as it is. "More options" opens the rest. Edit opens everything when the event has guests, a call, a place, notes or a repeat.
- Order: calendar, title, day and times, all day and repeat, guests, call, place, notes, reminder and busy or free, buttons.
- Title and buttons stay in place, only the middle scrolls. At 1180x480 the form is 464 high.
- Rows are 36 high, guests 30, list rows 28, suggestions 40. Icon 18, then 12. Fields and chips 26 high, radius 7, `CONTROL`. Quiet text on `CONTROL` or `HOVER` is `SOFT`, on `SELECTED` it is `TEXT`.
- Notes grow from 1 to 6 lines, then they scroll. Return makes a new line there, Command-Return saves. With guests, Command-Return does nothing.
- A list opens inside the form, below its chip. Only one is open. The middle of the form scrolls so that the list and its chip are in view.
- **Reminder:** No reminder, at the start, 5, 10 and 30 minutes, 1 hour, 1 day. A new event shows the usual reminder of its calendar. For whole days: the day before at 17:00 or 09:00, or 7 days before. The choice of a time does not go along to whole days.
- **Typed text is never lost without a way back.** Escape, the X and a click outside close the form at once, without a question. When something was typed, the line at the bottom says "Your text for … is not saved." with Open and Discard. Discard has Undo for 10 seconds, also with Command-Z. For an event with guests, Cancel throws it away.
- **Days:** an event of a day or longer has a row "Ends Fri, Jan 8". An end at 00:00 belongs to the day that starts then. A new start does not move the chosen last day. All day keeps every day, in both directions.
- **Buttons:** Create or Save without guests. Send to 4 guests for a new event, and No email next to it for a change; then "Fewer options" goes away to make room. "Send to 5 people" when a removed guest also gets an email. The owner is never counted. A repeated event has "Save…", and the line at the bottom asks the rest.
- **Guests:** at most 5 suggestions by name and address. Up, Down, Return. More than 6 guests become one line with the count, the answers and "Show all".
- **Google Meet:** needs `conferenceDataVersion=1`. The link can come later: ask again, then show "No call yet" with Try again. Removing shows a line through it, with Keep, until Save. Tried at the real Google on 2027-01-01: the link is there at once, Undo of removing brings back the same link, and a move, a new title, a delete and its Undo leave the call alone. Calls of other services stay, and only Google Calendar can remove them. A few seconds after making a call Google changes `etag` and `updated` of the event by itself, and nothing else. A new call for all dates replaces the own call of a date, so the line asks first.
- **Repeat:** seven choices, and "Until", with no end as the first choice. Other repeats from Google are shown in words and cannot be changed here. "Every weekday" is not there on a Saturday or Sunday. On the 29th to 31st, a monthly repeat says "Months without a 31st are skipped.", and a yearly one on February 29 says the same of years.
- A new repeat for an event that repeats already always changes all its dates, also the past ones. So the line has only "Change all" and Cancel, and Return does nothing. "Does not repeat" is not there, because all other dates would go away: choose an end instead. When a date was changed or deleted alone, or a guest answered only some dates, only Google Calendar can change the repeat. The same counts for an event whose own time zone has another day at that time.
- Tried at the real Google on 2027-01-02: all six repeats make the dates that the form promises, an event of one day can start to repeat and Undo makes it one event again, and another repeat for all dates comes back with Undo.

### Icons in the event details
Pictures of the app: `events-details-icons-dark` and `events-details-edit-dark`. Older pictures still show words next to these two icons.

- Edit is only the pencil, 24 round, like the three dots and the X next to it. Copy link is only the copy icon, 26 round, the same button as Copy sign-in link. After a click it is a check mark for a moment.
- Both keep a spoken name for VoiceOver: "Edit", "Copy link" and "Copied".

### Invitations and declined events
Pictures: `events-answers`, `events-answers-week-dark`, `events-answers-week-light`, `events-answers-month-dark`, `events-answers-month-light`, `events-invitation-dark`, `events-invitation-light`.

| | Week | Month | Search |
|---|---|---|---|
| You go | as before | as before | as before |
| Maybe | tint, bar in pieces: 6 on, 4 off | dot of 8, left half filled | "Maybe" in the second line |
| Not answered | no tint, 1 wide outline in the bar color | ring of 8, 1.5 wide | bar as an outline, "Not answered" |
| Declined | no box, past bar color, title `HOUR`, medium, struck through, on one line | past dot, title struck through | past bar, struck through, "Declined" |

- The outline, the ring and the half dot use the `check` color of the event. It is the bar color, a little stronger in light mode, so that a thin line stays easy to see. An open event under 15 minutes has a box of 12, or the outline would run through its title. A whole day with Maybe has the bar in pieces at its left end.
- A declined event has no Join and no reminder, is never the next event, and does not count as busy. Open and Maybe keep Join.
- Where Blood cannot strike text through, draw a 1 high rect as wide as the measured title.
- Details: Yes, Maybe, No below the calendar, 30 high. A click answers at once. A note is written first and goes with the answer to the organizer.
- An answer changes only the own answer, with `attendeesOmitted`. Tried at the real Google on 2027-01-01: the organizer sees the answer and the note, every other answer stays, and Undo brings back "Not answered". When the time changed since the owner saw it, no answer goes out and the new time shows.
- **What Google allows, the app allows** (`events-question-delete-theirs-dark`, `events-question-delete-theirs-light`, pictures of the app). An event that somebody else made, in a calendar where you may change events, changes like your own. Only a delete asks first, and names who made it and the calendar: "Delete “Team lunch”? Nora made it, in “Team”." It is the same question as for guests or for a repeated event, never a second one. Without those, the buttons are Delete and Cancel. Return never deletes an event of somebody else, also not one date of a repeated event. "Move to" is not there yet for such an event. Blocked time never writes into it: only the block knows about the two. A block that somebody else made never changes along, and the line says so.
- View-only events say why, with a lock, at the end of the details: who can change it, that you can only read the calendar, that Google made it from an email, or that birthdays change in Google Contacts or in your Google Account. When you can change the event in another of your own calendars, the line names that calendar. For everything else it names Google Calendar. An event that can change has no such line.

### Menus, moving and blocking time
Pictures: `events-menu-dark`, `events-menu-light`, `events-menus-and-links`, `events-length-dark`, `events-block-dark`, `events-blocked-dark`, `events-blocked-light`.

- Right-click menu: 224 wide, rows 28, radius 10, padding 4, `CONTROL` in dark and `POPOVER` in light. It stays 8 inside the window. Arrows, Return and Escape work. The right arrow opens the list of "Move to" and the left arrow closes it. A list that is higher than the window scrolls, and follows the keys. What is not possible is not in it, with one exception: for your own event with guests, or a repeated one, a quiet line says that it can't move. "Answer" on an invitation opens Yes, Maybe and No next to it. An answer from there never sends a note that is still being written.
- Keys for the event with open details: E, Command-C, Command-D, Delete. Command-V pastes. A copy has no guests and no call.
- **Another calendar:** in the same account at once, with Undo. The list also shows the calendars of your other accounts, each account under its address. There it is a new event first, and then the old one is deleted, in exactly the version that you saw. Just before that, and before every further try, the app reads both again. It deletes only when the new one is there, says the same as the old one, and has its new link. So it can be there twice for a moment, but never gone. When the second step fails, both stay and the line says so. Undo brings the old one back first, with its old link. The new event keeps time and time zone, place, notes with formatting, color, reminders, busy or free, and private. The usual reminder of the old calendar goes along as an own one, when the new calendar has another. When it would lose something, the line asks before: "It gets a new Google Meet link. The old link stops.", "It loses its Google Meet link.", "It loses the link to its call.", "It loses its room." or "It loses its label.", with Move and Cancel. Return does nothing there. Events with guests, repeated events and events with blocked time stay. Google only moves normal events, no focus time or birthdays ([move](https://developers.google.com/workspace/calendar/api/v3/reference/events/move)).
- **Blocked time:** an own private event called "Busy", without place, notes, guests or reminder. Both know each other through `extendedProperties.private`: the own event keeps the calendar and the id of the block, and the block keeps only the id, so that no address of a private calendar goes into a work calendar. The week shows one event with two bars, 3 wide and 2 apart. When the private calendar is hidden, the block shows as "Busy", and its details say where it can change. Move, length and delete go to both, with one Undo. The private event always goes first, also in Undo, so that it never depends on the block. Only Remove takes the block away first. Every line names the private event and says what happened to both, such as "“Dentist” is changed, but not its blocked time." When the block is not loaded, not there or has another time, the line says that it did not change. Then the details say so too, and there is no second "Block time in…". "Block time in…" is in the menu with the three dots and in the right-click menu. There, "Remove the block in Work" takes it away. When the block has another time, the details say "Now 17:00–18:00 there, changed in Google." with Match, which moves only the block, with Undo. An event that repeats cannot block time yet.
- **Blocked time of an event that you can only read,** such as an invitation: the same menus, and the same one event with two bars. The app never writes to such an event, so only the block knows about the two. When the organizer moves the event, nothing happens by itself: both show, and the details say "Still 12:00–13:00 there." with Match. When you decline it, the block stays "Busy", its details say why, and you can delete it like any event. When the event is not in the loaded calendars, the details of the block say only that. Just before it makes a block, the app asks Google for an older one, and then makes no second.
- **Links:** a web address in the notes stands on its own line and opens in the browser, only http and https. A long one is shortened in the middle, never in the name of its site, and without "https://". The place opens a map: Google Maps, or Apple Maps when Settings > Events says so.

### Settings
Pictures: `settings-view-dark`, `settings-view-light`, `settings-account-dark`, `settings-account-light`, `settings-general-dark`, `settings-events-dark`, `settings-reminders-dark`, `settings-shortcuts-dark`, `settings-menu-dark`, `settings-mouse-dark`, `settings-small-dark`, `settings-sign-in-again-dark`, `settings-no-account-dark`.

- **Panel:** 760 wide, `min(480, window height - 90)` high, radius 16, in the middle, but at least 74 above the bottom, so the line with Undo stays free. At 1180x480 it is 390 high and starts at 16. Same size on every page.
- **List:** 232 wide, padding 18 top and 10 sides, rows 30, 2 apart, radius 8. Icon 16, then 10, text 13.5 medium. "Settings" 17 semibold. In a low window: 14 at the top, 6 below "Settings", 10 above "Calendar accounts".
- **Page:** padding 18 top and 28 sides, title 20 semibold, rows 42 high, 62 with a second line, 36 for shortcuts. A 1 wide line between rows, 16 between groups.
- Switch 34x20 with a knob of 16. Menu button 28 high, radius 8. Parts 28 high, as Day, Week, Month. Open menu: radius 10, rows 28, 4 below its button. Calendar rows 34, checkbox 16.
- **Colors:** list `SIDE`, chosen row `SIDE_WEEK`, page `GRID`, lines `LINE`, menu button `CONTROL`, row under the mouse `TRACK`, open menu `POPOVER` with `EDGE`. New: switch on and main button `#3672E0` dark, `#225FDB` light. Switch off `#505159` dark, `#C9CCD4` light.
- It opens on Calendar view, and without an account on Add calendar account. A click anywhere on a switch row changes it and saves at once. Escape closes an open menu first. Only the calendars scroll, and long names end in "…".
- A signed-out account has a sign in the list and "Sign in again" on its page, not in red.
- Settings now chooses light or dark, the time format, and the start of the week. Sections 3 and 5 say what Auto, System and the first start show.
- Time examples are always 14:30 and 2:30 PM. Show reminders is off until the owner turns it on, also when a picture shows it on.
- The Google sign has four colors. Try `canvas` first. If that fails, use a plain gray "G" and show it to the owner.

### Menu bar, reminders and closed window
Pictures: `menu-bar-dark`, `menu-bar-light`, `menu-bar-menu-dark`, `menu-bar-menus`, `reminders`, `reminders-question-dark`, `reminders-question-after`, `closed-window`.

- **Menu bar:** a calendar with today's number. From one hour before, the title and the minutes. For a call it becomes a camera from five minutes before. "now" for the first five minutes. A title is cut after 24 characters. There is no Join button in the menu bar: **Join is the first line of its menu.**
- **Menu:** Join, the rest of today, or the next day with events when today is over, then Open Dcalendar, Settings and Quit.
- **Reminder:** title, time, and the call or the place. Join is the only button, and there is no Snooze. After sleep, an event with a call still reminds until it ends, others until 10 minutes after the start.
- "Get a reminder before your events?" comes once, after What’s new is closed. Only after Turn on does macOS ask.
- Closing the window does not end the app. The Dock, the menu and a reminder open it again.

### View choices
Pictures: `views-no-weekend-week-dark`, `views-no-weekend-week-light`, `views-no-weekend-month-dark`, `views-week-numbers-dark`, `views-week-numbers-off-month-dark`, `views-sunday-week-dark`, `views-sunday-month-dark`, `views-12-hours-week-dark`, `views-12-hours-month-dark`, `views-times-by-width`, `views-small-months`.

- **Weekends hidden:** day width = (window - 75.5 - panel) / 5. At the right of Friday: "Sat", "Sun" or both in 12 pt, with up to 3 dots of 6 in the calendar colors, when something is hidden there. When the week starts on Sunday or Saturday, a hidden day before Monday has its date: "Sat 2". A narrow column has only the dots. A click shows all seven days until the owner goes to another week. Search and the small month do the same, and Today does it on a Saturday or a Sunday. An event that goes on into the weekend gets an arrow. The small months always show seven days.
- **Week numbers** are off at first. On: "Week 1" after the year, 13.5 pt in `HOUR`, and a column of 22 with 10.5 pt text in the small month. The number is that of the week's Thursday, for every week start. Off: **the left column of the month goes away**, the days get wider, and a click on a day number opens its week.
- **Week start** Monday, Sunday or Saturday. Saturday and Sunday stay gray wherever they stand.
- **Small months:** none to three, one at first. The panel scrolls.
- **12-hour times:** "9 AM" at the left, "10:20 AM" at the red line, "9:30–10:30 AM", and "11:00 AM–12:00 PM" when the two differ. When space is short: the range, then the start, then no time. Never cut a time. In the month the time is 58 wide instead of 37, and it goes away when a day is narrower than 150.

### First start and empty states
Pictures: `start-dark`, `start-light`, `start-waiting-dark`, `start-failed-dark`, `empty-week-dark`, `empty-hidden-calendars-dark`, `empty-offline-dark`, `empty-not-loaded-dark`, `empty-signed-out-dark`.

- **First start:** a card 400 wide, radius 16, `POPOVER`, title 20, text 14, button 32 high in the blue of the main buttons (`ACTION`, text `ON_ACTION`). Next to the button only the copy icon, the same as next to "Add calendar account" in Settings: it copies the sign-in link and then shows a check mark. Only when there is no account. After Cancel it says "Sign-in stopped", and offers "Sign in without names" as a link 12 below the button.
- **No Google client:** only in an app without the client of the releases, or with a damaged `google-client.json`. The card of the first start says "Dcalendar needs your Google file", with Choose file… and no copy icon. The file can also be dropped anywhere on the window. A right file continues the sign-in by itself, and a wrong one changes only the text. With accounts, the line at the bottom says the same. Picture: `.build/dcalendar --sample start-no-file`.
- **Empty week:** one line of 13 in the all-day row, only when everything is loaded. "Next: …" uses weeks that are already loaded. The date is written as in the details: "Tuesday, February 9". Hidden calendars use the same place, with Show all.
- **Old events:** the line says from when they are, with the time of the last good load: "from 09:12", "from yesterday, 09:12" or "from Monday, January 4, 09:12".
