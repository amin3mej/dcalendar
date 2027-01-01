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
| Event background | 0.34 / 0.055 | 0.94 / 0.033 |
| Title | 0.94 / 0.05 | 0.37-0.45 / 0.13 |
| Time | 0.84 / 0.07 | 0.43 / 0.11 |
| Past: bar | 0.57 / 0.10 | 0.71 / 0.11 |
| Past: background | 0.29 / 0.033 | 0.96 / 0.012 |
| Past: title | 0.83 / 0.04 | 0.46 / 0.06 |

Gray Google colors stay gray. Text on an event has a contrast of at least 4.5:1. Yellow and gray need an extra look, because the designs do not show them.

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
- **Shortcuts (Mac):** hold Command to see them. D, W, M for views, T for today, arrows for previous and next, C to create, / to search, G for the mini month, Command-J to join, Command-Z to undo, Command-comma for settings.
- **Hover** never opens anything and never moves anything.
- **Search (Mac):** a panel below the search button, 400 pt wide, in the style of the event details. The button or `/` opens it; Escape, the X or a click outside closes it. Coming events stand first, the nearest on top, then past ones, the newest on top. A repeated event shows only its nearest date in each part. Up and Down choose, Return or a click jumps to the event in the open week or month and opens its details.
- **Settings (Mac):** a panel in the middle of the window over a dark layer, 480 pt wide, opened by the gear. Escape, the X or a click outside closes it. It has one card per Google account: email, status, Sign in when Google signed it out, Remove, and a checkbox per calendar. A long list scrolls inside the panel. Remove works at once and offers Undo in the line at the bottom. There are no other settings.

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
