# What Google does

Read this before you change a request in `write.blood`, `series.blood`, `following.blood`, `guests.blood`, `answer.blood`, `meet.blood`, `repeat.blood` or `block.blood`. What the owner sees is in [DESIGN.md](DESIGN.md). Permissions and the setup at Google are in [PLAN.md](PLAN.md#google).

"Tried" means that the real Google did it with the test accounts, on 2027-01-01 and 2027-01-02.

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

## Google Meet
- It needs `conferenceDataVersion=1`. The link can come later: ask again.
- Tried: the link is there at once, Undo of removing brings back the same link, and a move, a new title, a delete and its Undo leave the call alone. A few seconds after making a call Google changes `etag` and `updated` of the event by itself, and nothing else. A new call for all dates replaces the own call of a date.

## Another calendar
- Google only moves normal events, no focus time or birthdays ([move](https://developers.google.com/workspace/calendar/api/v3/reference/events/move)).

## Blocked time
- The event and its block know each other through `extendedProperties.private`: the own event keeps the calendar and the id of the block, and the block keeps only the id, so that no address of a private calendar goes into a work calendar.
