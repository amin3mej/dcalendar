# Dcalendar

A simple Mac calendar for Google Calendar, written in [Blood](https://github.com/anomalyco/blood).

![A week in Dcalendar, with sample events](design/app.png)

I made it for one person: me. It shows my week, what is next and how long I am free, and I can join a call with one click. It does not try to do everything, and [docs/goals.md](docs/goals.md) says what stays out.

You are welcome to use it too, and to read the code. It is free, and it comes as it is. [docs/privacy.md](docs/privacy.md) says what happens with your data.

## Install

You need a Mac with Apple silicon and macOS 15 or newer.

1. Download [Dcalendar.dmg](https://github.com/amin3mej/dcalendar/releases/latest/download/Dcalendar.dmg) and open it.
2. Drag Dcalendar onto Applications, and open it from there. macOS asks once if you want to open an app from the internet.
3. Click Sign in with Google. Google says that it has not verified this app. To go on, click Go to Dcalendar (unsafe). If you don't see it, click Advanced first. Then tick both boxes for calendars. The boxes for contacts are only for the names of guests.
4. Add more accounts in Settings.

Until Google has verified the app, only 100 accounts in total can sign in. After that, use [your own Google project](#your-own-google-project).

New versions come by themselves. Click Restart when Dcalendar says that one is ready.

## Build it

You need a Mac with Apple silicon, macOS 15 or newer, Xcode 26 or newer, and the version of Blood in [workspace.blood](workspace.blood).

```sh
scripts/app
.build/dcalendar --sample
```

This shows a sample week. Only an app in `/Applications` uses real calendars, and one that you build needs your own Google project.

## Your own Google project

Make a Google project with the Calendar API and the People API, and an OAuth client for a desktop app. Download its file, and never share it. An app that you built asks for the file at the first sign-in. For the app from the download page, save the file as `~/Library/Application Support/Dcalendar/google-client.json`. Your own file always wins. Then sign in again, because a login belongs to one project.

## Problems and ideas

I don't take pull requests (a good detailed issue is the new equivalent of a pull request). Leave out private details, because everybody can read it, and report security problems [in private](https://github.com/amin3mej/dcalendar/security/advisories/new).

## License

[MIT](LICENSE.txt). The app contains parts of Blood, which has the MIT license too.
