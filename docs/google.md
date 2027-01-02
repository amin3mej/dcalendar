# What Google does

Read this before you change a request in `write.blood`, `series.blood`, `following.blood`, `split.blood`, `unfinished.blood`, `guests.blood`, `answer.blood`, `meet.blood`, `repeat.blood`, `block.blood` or `over.blood`. What the owner sees is in [design.md](design.md). Permissions and the setup at Google are in [plan.md](plan.md#google).

"Tried" means that the real Google did it with the test accounts, on 2027-01-01 and 2027-01-02.

## Who may change an event
Tried on 2027-01-02, with a test calendar that one test account shared with the other:
- "Make changes to events" (`writer`) and more allow every change to an event, whoever made it. The answer of Google names the person in `creator`, and the calendar is `organizer.self`.
- "Make changes" without private events (`writerWithoutPrivateAccess`): a private event comes without its title, `creator` and `organizer`, and every change to it gets 403.
- Right after a calendar is shared, Google says yes and no by turns for some seconds.
- An attachment, `source` and the fields of other apps stay as they are when a `PATCH` names only another field.
- A guest can write a new title, time or place, but only into the own copy, also with `guestsCanModify`. The organizer does not get it. A guest who invites somebody does reach the organizer. With `guestsCanInviteOthers` off, Google says yes and does nothing.
- When a guest deletes an invitation, the organizer sees "declined". `status` alone does not bring it back, the own answer in the same request does.
- A birthday that was made by hand takes a new title, day and reminder, and no place or notes. Only all its dates together: every change to one date gets 400 `eventTypeRestriction`, also a delete. Busy or free and another repeat get the same.
- An event from Gmail takes its color, reminders, visibility, busy or free, status, guests and extended properties ([event types](https://developers.google.com/workspace/calendar/api/guides/event-types)). Not tried.

## Emails to guests
What Google writes, read on 2027-01-01:
- `none` means "No notifications are sent." For a new event there is a warning: "significant adverse effects, including events not syncing to external calendars or events being lost altogether for some users" ([insert](https://developers.google.com/workspace/calendar/api/v3/reference/events/insert)). The pages for [patch](https://developers.google.com/workspace/calendar/api/v3/reference/events/patch) and [delete](https://developers.google.com/workspace/calendar/api/v3/reference/events/delete) do not have this warning.
- "Any future changes made by the organizer to the event are propagated to the attendees", such as the time, title and description. Some guests only get an invitation into their calendar after they answer the email ([guide](https://developers.google.com/workspace/calendar/api/concepts/inviting-attendees-to-events)).
- So guests with Google Calendar probably see a change without an email, and guests with another calendar probably never hear of it. Google does not say this in one place.

Tried, with a second test account that has Google Calendar:
1. With `none`, the guest sees a new time, a new guest list, a removal and a delete after 1 to 2 seconds. A new event with `none` arrived too, but Google warns about it, so the app never makes one.
2. A guest with another calendar: not tried, because there is no such test account.
3. Undo after No email: the old time comes back for the guest, and a removed guest gets the event back, with the old answer. But **a new time resets the answer of every guest**, and no Undo brings the answers back.
4. Dates of a repeated event that were changed alone: see [all dates of a repeated event](#all-dates-of-a-repeated-event).
5. Deleting all dates with Send takes them out of the calendar of the guest too.

How the app sends:
- Send uses `sendUpdates=all` and No email uses `none`. Always set it, because Google's default is `externalOnly`.
- `sendUpdates=all` comes only from a click on Send. The click gives the change one permit for exactly the people that the button named, and the request that writes takes it away. `src/write.blood` stops every such request without a permit, before it leaves the Mac. A change to an event with guests that nobody decided about is never written, whatever part of the app starts it. Undo never sends.
- Answers of guests give an event new versions all the time. So the app keeps the whole event as Google sent it, and goes on when nothing differs except these answers, `etag` and `updated`.
- `attendees` is written as a whole list. So the app makes a new guest list from the newest one at Google, with only the changes of the owner. Then answers, optional guests and rooms stay.
- When the connection breaks during Send, look at Google first. Never send twice by itself. After a lost answer, Check again only looks at Google. It never sends, also for all dates.
- New guests for all dates are refused when a guest answered only some of the dates. Nobody knows yet what Google does with these answers: a trial needs a third test account.
- All dates of a repeated event can change only when every date has the same guests.
- The owner is a guest of an own new event only in the main calendar. In another calendar Google would make a second copy.

## Answers to an invitation
- An answer is not a change to the guests: it always goes to the organizer. It uses `externalOnly`, because Google writes that `all` tells all guests and does not say if an answer is different. An organizer with Google Calendar sees the answer there, without an email. One with another calendar gets Google's email.
- It changes only the own answer, with `attendeesOmitted`. Tried: the organizer sees the answer and the note, every other answer stays, and Undo brings back "Not answered".

## All dates of a repeated event
Tried:
- A new time resets every date that was changed alone, and **brings back dates that were deleted alone**. Moving all back does not restore them. So the app writes the deleted dates into the same request as `EXDATE`, and then they stay deleted, also after Undo.
- A new title, place or text replaces the own one of a date, and keeps its time and color. A new length keeps them too. Deleted dates stay deleted.
- A deleted series comes back with "confirmed", with the dates that were moved or renamed alone. Dates that were deleted alone come back too, so Undo sends `EXDATE` here as well.
- When a date lands on the same day and hour where one was deleted alone, Google keeps it hidden. The app refuses that move.
- All six repeats make the dates that the form promises, an event of one day can start to repeat and Undo makes it one event again, and another repeat for all dates comes back with Undo.

## This and all following
Google has no single request for it. Tried on 2027-01-02, without guests:
- Ending the rule with `UNTIL` removes the later dates and forgets what was changed alone. With the old rule back they come back plain: an own title, place, time, color and busy or free are lost, an own reminder stays. Dates that were deleted alone come back too, except with `EXDATE`. A PATCH to the number of an old date brings its own changes back.
- A new series with another time, `EXDATE` and the rest of `COUNT` has the right dates, also over the change of the clocks. With the `conferenceData` of the old series it has the same call and link. Both can exist at once, and deleting the new one leaves the call of the old one alone.
- A number that is used or was deleted answers 409 to a new event. A number that never was answers 404.
- Writing one date gives the whole series a new `etag` and a new `updated`. Nothing else in the series shows it.
- A changed reminder always gives a new `etag`, and a request with the old one answers 412. `updated` stays the same for a single event, and changes for a series.
- `created` has whole seconds only. In a new event that nobody touched, `updated` was less than one second later.
- Google writes the parts of a rule in its own order, so compare them part by part.
- `instances` lists 250 dates at a time if you do not ask for more, and the changed ones come last.
- Every color is a label. Each calendar has its own list, `labelProperties.eventLabels` of `calendars.get`, with an id for each color. In the test calendars no label had a name. `calendarList` does not have the list. Tried on 2027-01-02:
  - Writing `colorId` sets the `eventLabelId` of that color by itself, so every event with a color has one.
  - `eventLabelId` alone is ignored without a word, and next to a `colorId` the color wins, also with an id of another calendar. Google asks for `eventLabelVersion=1` to write it, which the app does not use.
  - `"colorId":null` takes color and label away. An empty text gets 400.

## Google Meet
- It needs `conferenceDataVersion=1`. The link can come later: ask again.
- Tried: the link is there at once, Undo of removing brings back the same link, and a move, a new title, a delete and its Undo leave the call alone. A few seconds after making a call Google changes `etag` and `updated` of the event by itself, and nothing else. A new call for all dates replaces the own call of a date.

## Another calendar
- Google only moves normal events, no focus time or birthdays ([move](https://developers.google.com/workspace/calendar/api/v3/reference/events/move)).
- To another account Google cannot move an event, so the app makes a new one and deletes the old one. Tried: the new event keeps time zone, notes with formatting, color, reminders, free and private, and has its own Meet link at once. After Undo the old event has its old link again.
- Tried: a changed reminder gives an event a new `etag`. But `updated` stays the same for a single event, so `created` and `updated` alone do not prove that nobody changed it.

## Blocked time
- Only the block knows about the two: it keeps the id of the event in `extendedProperties.private`. Nothing goes into the event, because these fields are private to a calendar and not to a person. Tried on 2027-01-02: everybody who may see the details of the events in that calendar gets them too, also with read access only. A guest does not get them, and neither does somebody who sees only free and busy. A private calendar can also be shared later.
- A repeated block, tried on 2027-01-02:
  - Every date of it has the hidden fields of its series, also a date that was changed or deleted alone.
  - Two series with the same first date, zone and rule have the same endings in the numbers of their dates, such as `_20270111T130000Z`. A date keeps its ending when it is moved alone.
  - A repeated event without a time zone is refused (400).
  - `events?iCalUID=…&showDeleted=true` gives the series and only the dates that were changed or deleted alone, in one request. `privateExtendedProperty` does the same for a block.
  - A new end keeps the dates that were changed alone. A new time resets them and brings deleted dates back, and the numbers of all dates change.
  - A deleted series comes back with "confirmed" and a new time and rule in one request, with plain dates. Making it again with the same number answers 409.
  - `q` finds a block of Notion Calendar by the words in its notes.
- Older events can still have a link to their block, with the id of the other calendar. The app takes it out with the next change to that event, when it finds the block. Undo does not write it again.
