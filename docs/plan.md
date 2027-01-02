# Plan

## Where we are
The Mac week view works, light or dark as the Mac is or as the owner chooses, with real Google calendars, from more than one account. The month view and the mini month work too. Settings adds and removes accounts and remembers which calendars you show. Reminders, the next event in the menu bar and opening at login work while the window is closed. Search finds events in every account. Keys work in the week and in the month, and holding Command shows them. You can create, move, edit and delete simple and repeated events, with Undo, and choose how an event repeats. You can answer invitations, invite guests, add a Google Meet call to an event, and block its time in another calendar. Day is drawn but does nothing yet.

## Next
1. "Repeats" and the reminder in the details.
2. iPhone.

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

## Known limits

### Blocked time
- The block of a repeated event with more than 20 dates that were moved alone is not made or changed. Old dates count too.
- Blocked time follows only changes made in Dcalendar. After a move in Google Calendar or on a phone, the event and its block show as two events with two times.
- Remove takes the block of a repeated event away on all dates, not on a single one.
- When an event has blocks in two calendars and the app is closed while the first one follows, the next start offers Match only for that one. The details of the event offer it for the other.
- A block that starts in a later week than the loaded ones does not follow a change of all dates, and the line says nothing. Its details there offer Match.
- "This and all following" from a date that was moved alone to a later day blocks the dates after it, but not that one.
- When all dates move to another day on the phone, a block from one date on keeps its old first day after Match. So it can have one date more or less.
- When the later dates are deleted on the phone, the block of a single one of them can go to the date before after the next change of all dates. This needs an event that repeats every day.
- When somebody splits a repeated event on the phone, the later dates are a new event without a block. The block ends with the old event after Match.
- When all dates change, the app takes the blocks of single dates along in every calendar where it has loaded a block of this event. One in another calendar, in a week that is not loaded, stays as it is.
- When a change of all dates deletes blocks of single dates and its first try was cut off, Undo may not bring all of them back.
- A block of Notion Calendar that lost its text in the notes, or that an older or newer version of Notion Calendar writes in another way, stays a second event.
- When two of your events have the same time and each has a block of Notion Calendar, all four show, because the app cannot tell which block belongs to which event.
- When you change only busy to free, the block of Notion Calendar shows again, and the line does not name it.
- When the same meeting is in your calendar and in one of somebody else where you may write, the copy of the other person can get the two bars of the Notion Calendar block.
- When the answer of Google to a move gets lost, the line does not say that the block of Notion Calendar stays.
- When somebody invites you and also shares their calendar with you, and you block time from the copy in their calendar, the block belongs to your invitation. It does not follow when you change that copy.
- When the block of an event is not loaded, for example because its account is signed out, a change to the event does not say that the block stays. After the next load both show, with Match.
- An event whose block is not loaded can move to another account. It is a new event there, so the block does not belong to it any more.
- When an event changed in Google since the last load, its new block gets the old time. After the next load both show, with Match.
- An older link to a block stays in a deleted event until Google empties its trash, because a delete changes only the status.
- The app looks for an older block only in the chosen calendar, and only for blocks of the account that makes the new one. So two of your own accounts that share a calendar can make two blocks, when the first one is not loaded.
- When the account of the blocked time was removed from Dcalendar, the block stays at Google as it is. Sign in to that account again to change it.
- A new time zone of the Mac in the second between the two requests can give the block another time than its event. Both then show.

### Loading
- One account loads at a time. Give each its own worker if several accounts make a week feel slow.
- Loaded weeks stay in memory until the app quits, with their notes and guests. Closing the window no longer ends the app, so this can now be many days. Keep only the newest ones if the app gets too large.
- A calendar with a problem is asked again after 1, 2, 4, 8 and then every 15 minutes. Without internet the app tries every minute.
- Google is asked once for a whole month, with one request for each calendar. Ask for the months before and after in advance if moving feels slow.

### Week and month
- Every all-day row is shown. Fold them if weeks with many all-day events get in the way.
- A month day with more events than fit shows how many are left out. A click opens that week. Add a list of the day if that is too slow.
- An empty week names the next event from weeks that were loaded in the last 20 minutes, and from the coming weeks that the reminders load. That is four weeks after this one.
- In the month, nothing says that all calendars are hidden or that a month is empty.
- An event that is marked as free still counts for "40 min free" and for the next event.

### Reminders
- Google does not tell apps the usual reminders of all-day events. Such an event only reminds when it has a reminder of its own.
- An event that is new or changed in Google reminds after the next load, at most about 16 minutes later.
- While another week or month is open, today is loaded too, every 15 minutes. That is one more request for each calendar.
- When a reminder comes due while the Mac sleeps, it comes after waking: with a call until the event ends, without one until 10 minutes after the start. Several for the same event become one. Without internet it waits two minutes for Google first, because the event can have moved.
- Events are not saved on the Mac. After a start without internet no reminder can come before Google answers. The menu says that today is not loaded.
- macOS does not tell the app when a Focus hides its messages.

### Changes and Undo
- Undo is for the last change only, for 10 seconds.
- An event can change when it is in a calendar where you may change events and is not an invitation. Everything else is read-only for now.
- Birthdays from Google Contacts and events from Gmail are only tried on the fake Google, because nobody can make them for a test. What they allow is from the documentation of Google.
- Focus time and out of office are only tried on the fake Google, because the test accounts cannot have them. When Google does not allow a change there, the line says so. One that lets Google decline meetings stays closed, because nobody knows if a change makes Google decline again.
- An event with details that the app does not know cannot move to another calendar yet, and "this and all following" is not possible for it, because a new copy would lose these details.
- The line that says why an event cannot change does not name your second account when that one can change it. For an old event without a known organizer it speaks of a calendar that is not there.
- When you set a question aside, the event can still arrive at Google later. For one hour the app knows it, and the same event typed again is not doubled. After a restart it has forgotten the question: then the same event typed again can be there twice.
- The app saves one change at a time. While it is not clear if a change arrived, it writes nothing else until you try again or set it aside.
- When an answer from Google gets lost, there is no Undo for that change.

### Event form
- Quitting with a half-typed event loses its text.
- Notes with formatting can only be changed in Google Calendar. The field for notes shows six lines. Longer notes scroll with the cursor, not with the wheel, because Blood cannot do that yet.
- The form changes the reminders that show a message on the Mac. An own reminder by email always stays, and can only be removed in Google Calendar. Choosing an own reminder ends the usual ones of the calendar, also one by email.
- "No reminder" on whole days comes back as the usual reminder when the event gets a time again in a later edit. Google's answer does not show the difference. The form shows what will be saved.
- Google never says that a whole-day event has a usual reminder, so the form says "No reminder" for it.

### Copying, moving and dragging
- An event moves to another calendar only from the right-click menu, not in the form. Events with guests, repeated events, and events with blocked time stay. Google does not document that it checks the version for a move, but it does, and `scripts/try-google` tests it.
- A copy of whole days, and whole days that go to another account, get the usual reminder of their calendar, because Google does not say if the original had one.
- When a move to another account was cut off and the new calendar is no longer shared with you at the next start, the app takes the new event for deleted and does not ask. Nothing is deleted.
- Some seconds after Google makes a Meet link, it gives the event a new version by itself. When a move is cut off in that time, the app cannot tell this from a real change. Then it offers only the button that is still safe, or deletes nothing and says that it cannot tell.
- Command-V does nothing in the month. There, paste from the right-click menu of a day.
- When you gave a color in Google a name of your own (a label), the app does not show that name. A copy or a move to another account takes only the color along, and does not say so, because the event does not tell if its label has a name. Only `calendars.get` has the list of labels, and the app may not ask for it: that needs the permission `calendar.calendars.readonly`, so a new sign-in for everybody and a new check by Google.
- Dragging with Option does not make a copy. Use Command-D.
- When the account of a copied event is removed, a paste goes to your usual calendar, which can be in another account.
- Dragging works in the week, not in the month. For another week, use Edit.
- While you drag in the grid, it does not scroll by itself.

### Answers to an invitation
- You can answer only invitations in the main calendar of an account. A calendar that somebody shares with you has no answer buttons, because the answer would be theirs.
- An event shows an answer only in the main calendar of an account, because in every other calendar Google names the answer of that calendar's person. So an event that your partner declined looks like any other event in their calendar. It counts for "40 min free", and has Join and a line in the menu bar.
- When you say No to an event that also stands in a shown calendar of your partner, the menu bar still lists that copy.
- A note that was not sent yet stays with its event until the app quits.
- Google does not document who gets an email after an answer with `externalOnly`. Other guests with another calendar could get one.

### Guests and calls
- A new time resets the answers of all guests, also with No email. Google does that, and Undo cannot bring them back.
- A group address counts as one guest, because Google does not tell apps how many people are behind it.
- The app cannot tell if an email arrived. It only knows what it asked Google to send.
- The names of guests stay in memory and load again every hour and after each start. Nothing of them is saved.
- The app reads at most 10,000 people from each list: your contacts, other contacts and the directory. In a larger company some names are missing. Ask Google for single addresses then.
- An account that refused the contacts keeps a quiet "Sign in again to see names of guests" in Settings.
- When an admin blocks the contacts, Google refuses the whole sign-in on its own page and tells the app nothing. After Cancel, the line, or the card of the first start, offers a sign-in without names.
- When a call has only a link that the app refuses, such as one with a user name in it, the details say that Google made no link.

### All dates of a repeated event
- An event from another time zone gets no repeat when its first date is on another day there. The app looks only at the first date, so summer time can still move later dates to another day.
- Undo of a new time and a call together for all dates is not possible once Google gave the event a new version. The line says so, and nothing is lost.
- When all dates of a repeated event get a new time, dates that were changed alone lose that. Google does it. The line says so first, and then there is no Undo.
- All dates of a repeated event with guests can change only when every date has the same guests. New guests for all dates need a series without dates that were changed alone, and have no Undo.
- All dates of an event every two weeks can move only inside the week.
- All dates cannot move onto a day where one date was deleted or changed alone. Google would hide the date that lands there. Another time of the day works.
- All dates of a monthly or yearly event can change their time, but not their day. Google Calendar can do that.
- All dates cannot change to whole days or back.

### This and all following
- When you change "this and all following" of a repeated event that somebody else made, the later dates are a new event that you made. A later delete of them no longer names the other person, and their own reminders on those dates can be lost.
- When the app is closed in the middle of Undo of "this and all following", later dates that were changed alone can stay plain. Nothing is deleted.
- "This and all following" does not change events with guests, and it does not change whole days into times or back. Google Calendar can do that.
- After "This and all following" changed the time, a later date that had an own time keeps its old time.
- When a change of "this and all following" is cut off while the app writes the dates that were changed alone, or in the middle of its Undo, the app cannot know who wrote last. Then it deletes nothing: both parts stay, and the line says so.
- When the answer to the first request is lost, the app knows its new series only by Google's times and the reminders. Google gives the time of creation in whole seconds. So if somebody else changes that series less than two seconds after it was made, the app can take that change for its own, and Undo then deletes it.
- When the answer to the first request is lost and the change also adds a call, the app can say "not clear", because Google fills in the call later by itself.
- When the power fails while `unfinished.json` is written, the app does not ask at the next start, and the later dates can be there twice.
- When somebody deletes the old series during a change that was cut off, the line says that it is changed, and the new series stays.
- Undo of "this and all following" writes the old rule back and then each later date that was changed alone, because Google forgets those. In an endless series the app knows only the dates that Google lists, so an own change far in the future can be lost.

### Search
- Search shows a repeated event once. When two accounts share calendars, that row can be the copy without your answer.
- Search asks Google for the addresses of people whose name matches, if they are five or fewer. With more, it finds them by name only in loaded weeks.
- Search asks every account for people from the contacts of all accounts, because the owner wants that. So the address of a private contact also goes to Google with the logins of the other accounts.
- Search looks two years back and one year ahead. It asks Google once for each shown calendar after a pause of 0.3 seconds in typing.
- Google does not document how it matches parts of words. Parts of words are only sure to match in weeks that are already loaded. Try it with a real calendar before changing this.
- Search shows at most 50 coming and 50 past events.

### Keys
- Single letters do not work as keys with a keyboard layout without these letters. Add the other letters in `shortcuts.blood` if that gets in the way.
- Only the first nine calendars, in the order of the panel, have a key.
- A key that is held down repeats, because Blood does not tell the app about it. Only Command-J waits: two seconds without a press for the same call.
- In the menu for the calendar of new events, the arrow keys can move to a line that is out of sight when there are more calendars than fit. Scroll to it, as search does, if that gets in the way.

### Settings and the Dock icon
- When macOS does not save `settings.json`, a choice works until the app quits and nobody is told. Say so in the line at the bottom if it ever happens.
- Undo after removing an account ends at the next action. Give it more time if that is too short.
- Tinted and clear Dock icons show as light or dark. Draw them when the owner uses that style.

### Updates and releases
- If the Mac turns off between the swap to a new version and its first window, and that version is broken too, an agent has to put the old one back. It is in `~/Library/Application Support/Dcalendar/Update/spare`.
- The old version comes back only when the new one opens no window within 45 seconds. Other faults need a new release.
- Updates are refused when Apple gives the developer certificate another name. An agent then installs once by hand, the only exception to the rule in AGENTS.md.
- A message that Google signed an account out comes before a new version, so the new version waits until the owner signs in again.
- What is new waits for a quiet moment, so without a connection it opens only when Google answers again.
- A release on GitHub with a wrong signature is never offered, but the app downloads it again every hour, about 12 MB, until a good one replaces it.
- After the first version from GitHub is installed, the app refuses versions signed on a Mac. When downloads fail then, an agent puts the app from the GitHub release into the update folder, under its version number.
- Apple notarizes every version from GitHub since 0.13.1. Older ones open on another Mac only with a warning. The key for it and the certificate are secrets of the environment `production`. The certificate ends on 2028-01-31, and a new one of the same team needs no other change.
- A later version cannot correct a line about an older one, because the lines are in the git tags.

### Blood
- Blood has no function for the name of a time zone, so `date` gives it.
- Blood has no command to scroll the grid, so the app sets the offset on the open window.
- Blood does not tell the app about light and dark, so `look.m` asks macOS. Drawing code does not know the mode either: every color carries both values, and `choose_colors` in `theme.blood` picks one in the finished frame. Look at it again with each new version of Blood.
- The contrast check finds a missing pair of colors only on the screens in `SCENES` of `look_tests.blood`. Add each new sample screen there.
- Shapes drawn with `canvas` need `in_mode(rgb(NAME), s.light)`, because Blood stores their colors in another form.
- Blood only wraps text, so the app shortens a long title itself.
- Blood keeps its Keychain service off workers, so `keychain.blood` declares the same C functions itself.
- Blood cannot add an item to the macOS app menu, so `menu.m` adds ours to the menu that Blood makes. Look at [issue 4132](https://github.com/anomalyco/blood/issues/4132) with each new version of Blood.

### Checks and tests
- On GitHub, a pull request that changes only documents skips the `app` check, and such a push to `main` starts no check.
- `scripts/try-google` ends with 0 when every step worked, 1 when one failed, and 3 when it could not run: no connection, Google is down, the test login ended, or Google's limit is reached ("quotaExceeded"). At that limit it stops at once. Google does not say how many invitations a test account may send, or when it may send again: its help says a few hours in one place and possibly a month in another. Only 1 is a mistake in the app.
- The logins of the two test accounts are in files that any program of the same Mac user can read. Google ends them after six months without a run. Then they need a new sign-in.
- The sign-in for a test account refuses every account with events in the last or next year. It cannot know an unused account of the owner, so its page shows the address.
- When the answer to making a test calendar gets lost, an empty calendar "Dcalendar test" stays in the test account, and the next run makes another one.

## Faster checks on GitHub
The whole check takes 12.5 minutes with 557 tests on two Macs (2027-01-02, one run; 19 minutes before #65 and #66). Go on when it takes more than 15 minutes again. The next ideas, together a guess of 1 to 3 minutes less:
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
