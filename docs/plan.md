# Plan

## Where we are
The Mac week view works, light or dark as the Mac is or as the owner chooses, with real Google calendars, from more than one account. The month view and the mini month work too. Settings adds and removes accounts and remembers which calendars you show. Reminders, the next event in the menu bar and opening at login work while the window is closed. Search finds events in every account. Keys work in the week and in the month, and holding Command shows them. You can create, move, edit and delete simple and repeated events, with Undo, and choose how an event repeats. You can answer invitations, invite guests, add a Google Meet call to an event, and block its time in another calendar. Day is drawn but does nothing yet.

## Next
1. "Repeats" and the reminder in the details.
2. iPhone, paused.

### Google allows it, the app not yet
The rule is: whatever Google allows an account to do with an event, the app lets its owner do. Small (S), medium (M) and large (L) say how much work is left.
- Another day for a birthday that was made by hand, for all its dates: part of "a yearly event to another day" below
- Invitations: your own reminder, busy or free, delete with Undo, inviting others, and a change that only your calendar gets: M
- The color of an event, in the form and in the right-click menu: S
- "Move to" for events that somebody else made: S, not tried at the real Google yet
- "Move to" for repeated events, for events with guests, and for events with blocked time: M each
- "This and all following" for events with guests: L, and for events with details that the app does not know: M
- Changing notes with formatting: L
- Blocking the time of a repeated event: L
- All dates to whole days or back, and a monthly or yearly event to another day: M each
- All dates of an event with different guests on some dates: L

## Faster checks on GitHub
The whole check takes 12 to 14 minutes with 666 tests on two Macs (2027-01-02; 19 minutes with 557 tests before #65 and #66). Go on when it takes more than 15 minutes again. The next ideas, together a guess of 1 to 3 minutes less:
- **Let more tests share a window.** Opening one is slow on GitHub's Macs. One window for all sample screens (`Desk.swap` in `look_tests.blood`) took the tests with their build from 914 to 703 seconds there, and saved almost nothing on a faster Mac. First count which tests can do it safely.
- **No fixed pauses with the fake Google.** `google_trial/block.blood` and `google_trial/repeat.blood` sleep about 15 seconds in one run. Only the real Google needs that. The test "one sign-in is enough for many runs" plays the program twice, so about 30 of its seconds are pauses.

Measured, and not worth it:
- More tests at once on one Mac of GitHub: Blood runs at most as many as the Mac has cores, which are three. Three test runs side by side were not faster, and two tests ran out of their 120 seconds.
- Keeping built parts between runs: about 13% of the building time, measured on another Mac, for up to 1 GB to load each time.
- Tests on Linux: only about 2% of the test time needs neither the app nor a window.
- A third Mac: each Mac first builds the programs for 3 to 4 minutes, so it would help less than the second one.

## Google
- The Google client file is never in the repository, because Google forbids it for public code. The release puts the client of a second Google project into the app, which is only for the public app. It comes from the secret `GOOGLE_CLIENT` of the environment `production`, as `shared-google-client.json`. Everybody can read it there. Google expects that from a desktop app, and nobody can open a calendar with it alone.
- A `google-client.json` in `~/Library/Application Support/Dcalendar` wins over the one in the app. A login belongs to one client. With another client in the secret, everybody must sign in again.
- Until Google verifies the app, 100 accounts can sign in, over the whole life of the project. Then Google refuses new accounts. A verification needs the full privacy text on our domain, proof of the domain, a reason for each permission, and a video.
- All users share the limits of one Google project: 10,000 requests in a minute.
- Google only allows "In production" with a public home page, a privacy page and their domain on the Branding page. Ours are https://calendar.djawadi.dev/ and https://calendar.djawadi.dev/privacy. The text of the privacy page is in `docs/privacy.md`. Keep it true when the app changes what it does with Google data. Google wants the full privacy text on the same domain as the home page. So `site/public/privacy.html` has the same words as `docs/privacy.md`: change both together, and put the page online.
- At sign-in the app asks for two permissions that it needs, `calendar.calendarlist.readonly` (the list of calendars) and `calendar.events` (events in all calendars), and for two read permissions for names (optional), or three with an own `google-client.json`. Google wants the smallest permissions that are enough. Logins from 0.7.1 to 0.13.1 have the whole calendar (`auth/calendar`) and go on without a question. Every change goes through `request` in `write.blood`, which only knows the addresses of events, and the end-to-end tests fail on any other one.
- `scripts/try-google` also asks for `calendar.calendars`, because it makes its own test calendars. That one gives no access to events, so the test still proves that the two permissions of the app are enough.
- Ask for a new sign-in only when a feature needs more, like colors, free times or settings.
- Google has no field for the order of calendars. The app has to keep an own order on the Mac.
- Names of guests come from the People API, with `contacts.readonly` (own contacts), `contacts.other.readonly` (people the owner wrote with) and `directory.readonly` (the company of a work account). No single permission gives all three, and none of them can write. The app asks for the directory, and uses it, only with an own `google-client.json`: Google wants to see every permission of the public project in a video, and no test account has a directory.
- A company's admin decides if other apps may read the directory. When it is off, names come from the contacts only.
- Always set `sendUpdates` when an event changes. It decides whether guests get an email.
