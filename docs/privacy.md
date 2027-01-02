# Dcalendar privacy

This page is for everybody who uses Dcalendar from [its download page](https://github.com/amin3mej/dcalendar/releases/latest).

Dcalendar uses the calendars and events in your Google accounts only to show them and to make the changes you ask for. It reads your contacts and the people you wrote with, only to show and find the names of guests. It cannot change them. If you use your own Google project, it also reads the company directory of a work account for this. When you search for a name, the app asks Google in each of your accounts for events with the people it finds in your contacts. So the email address of a contact from one account also goes to Google with the login of your other accounts.

The app on your Mac talks directly to Google. I made the app, and I never get your calendars, events, contacts or logins. Google shows me only totals, like how many accounts signed in, and how many requests of each kind the app makes and how many fail. The app has no server of its own, no ads and no tracking. It does not sell Google data or share it with anyone else, except in the cases below.

The app opens a website only when you click or use a key for it. The place of an event opens Google Maps, or Apple Maps when you chose it in Settings, and that website gets the text of the place. When the place is a web address, that website opens instead. Join and the links in an event open their own website. Each of these websites sees the internet address of your Mac too.

If you invite guests to an event, Google shares that event with them. If you answer an invitation, Google sends the answer and the note to the organizer.

The app also asks GitHub for new versions of itself. GitHub sees the internet address of your Mac then, like every website, but nothing about your accounts or calendars.

Logins and anything else the app saves stay on your Mac. Contacts are not saved. You can remove an account in the app, or end its access at any time at [myaccount.google.com/connections](https://myaccount.google.com/connections).

Dcalendar's use and transfer of information received from Google APIs follows the [Google API Services User Data Policy](https://developers.google.com/terms/api-services-user-data-policy), including the Limited Use requirements.

The source code is public. If you build the app yourself, or give it the file of your own Google project, this page does not cover that project.
