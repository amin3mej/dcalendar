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
| Switch: on, off | `#2563D6`, `#505159` | `#155ED7`, `#C9CCD4` |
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
- Week starts on Monday. 24-hour time, two digits: `09:30`. The iPhone hour scale may use `9`.
- Free time before the next event: **40 min free**. The Mac image says "Next in 40 min", so this is a change.
- Names: Day, Week, Month, Today, Join, Create, Undo.
- Month title: month in bold, year in regular.

## 6. Behavior
- **Move:** snaps to 15 minutes and shows the new time while moving. The old place stays visible as an outline.
- **Event without guests:** saved at once, with Undo.
- **Event with guests:** nothing is sent until "Send to 4 guests" is pressed. Until then the old time still counts. This comes from the iPhone design and also applies on Mac.
- **Details and create:** a popover that points to its event on Mac, a bottom sheet on iPhone.
- **Guests:** the name in your own contacts wins, then the one in your company's directory. Only these show alone. The mouse on such a name shows the address in its place. A name that somebody else wrote, in the event or in an email, always has its address below it in small text. Without a name, the address shows. A long address is never cut; under the mouse it shows its end.
- **Shortcuts (Mac):** hold Command to see them. D, W, M for views, T for today, arrows for previous and next, / to search, G for the mini month, Command-J to join, Command-Z to undo, Command-comma for settings.
- **Hover** never opens anything and never moves anything.
- **Left panel (Mac):** one month, not the two in `design/mac/08-mini-month.png`. The owner can choose none, one, two or three. Each month keeps the height of six weeks, so the calendars below never jump.
- **Declined events (Mac):** no box, only the bar or dot in the color of a past event, with gray text and the title struck through on one line. They offer no Join and do not count as busy. The owner can hide them in the week, the month and search.
- **Week numbers (Mac):** off at first. The month then has no column at the left, as in `design/mac/13-month-without-week-numbers-dark.png`, and a click on the number of a day opens its week. When they are on, the month has the column with the numbers again, the week shows "Week 1" after the year, and the small months show them at the left.
- **Top bar (Mac):** only search stands at the right. The + in the images is gone: a new event starts in the calendar itself.
- **Dcalendar menu (Mac):** About, Check for Updates…, Settings…, Services, Hide, Hide Others, Show All, Quit, with lines between them as in other Mac apps. Check for Updates answers in the line at the bottom: the new version with Restart, or for a few seconds that this one is the newest. Every other message goes first.
- **Search (Mac):** a panel below the search button, 400 pt wide, in the style of the event details. The button or `/` opens it; Escape, the X or a click outside closes it. Coming events stand first, the nearest on top, then past ones, the newest on top. A repeated event shows only its nearest date in each part. Up and Down choose, Return or a click jumps to the event in the open week or month and opens its details.
- **What’s new (Mac):** a panel in the middle of the window over a dark layer, 480 pt wide, as in `design/mac/09-whats-new.png`. The first line of the newest version is the title. When that version has a line with a picture, that line is the title, with the picture above it. The other lines are smaller, and older versions stand below, the newest on top. A long list scrolls, and a small window leaves out the picture. It opens once after an update that brings something the owner can notice, with the news of every version since the old one. It waits until no line at the bottom has something to say, nothing is being saved, and no other panel is open. OK, Escape or a click outside closes it. A click on the version at the bottom of Settings opens it again, with all versions.
- **Settings (Mac):** a panel in the middle of the window over a dark layer, 760 pt wide, as in `design/mac/11-settings.png` and `12-settings-account-dark.png`, opened by Command-comma or by "Settings…" in the Dcalendar menu at the top of the screen. Escape, the X or a click outside closes it. At the left stands the list: Calendar view, General, and one line per Google account with the Google sign, then "Add calendar account" with the copy icon for the sign-in link. At the right stands the chosen page. An account that Google signed out has a sign in the list. Its page has the number of calendars, Remove, a checkbox per calendar, and a card with "Sign in again" when Google signed it out or the names of guests are missing. Only the calendars scroll, and the list when it is too long. Every choice acts and is saved at once. Remove works at once and offers Undo in the line at the bottom, which the panel never covers. After Cancel of a sign-in, that line offers one without the names of guests, in case Google blocked it. The list shows only pages and lines that work.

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
Ask the owner before inventing these: Google sign-in, Mac Day view, no internet, sync errors, an empty week, an invitation you have not answered on Mac, and overlapping events on Mac.
