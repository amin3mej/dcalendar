# Dcalendar

A simple Mac calendar for Google Calendar, written in [Blood](https://github.com/anomalyco/blood).

![A week in Dcalendar, with sample events](design/app.png)

I made it for one person: me. It shows my week, what is next and how long I am free, and I can join a call with one click. It does not try to do everything, and [GOALS.md](GOALS.md) says what stays out.

You are welcome to read the code and use it for your own calendar. I don't offer the app or help with it.

## Install

You need a Mac with Apple silicon and macOS 15 or newer.

1. Download [Dcalendar.dmg](https://github.com/amin3mej/dcalendar/releases/latest/download/Dcalendar.dmg) and open it.
2. Drag Dcalendar onto Applications, and open it from there. macOS asks once if you want to open an app from the internet.
3. Dcalendar needs a file from your own Google project, `google-client.json`. [Build it](#build-it) says how to get one. If you have Dcalendar on another Mac, copy the file from there. In the Finder, choose Go > Go to Folder, type `~/Library/Application Support/Dcalendar`, and put the file there.
4. Click Sign in with Google. Add more accounts in Settings.

New versions come by themselves. Click Restart when Dcalendar says that one is ready.

## Build it

You need a Mac with Apple silicon, macOS 15 or newer, Xcode 26 or newer, and the version of Blood in [workspace.blood](workspace.blood).

```sh
scripts/app
.build/dcalendar --sample
```

This shows a sample week. Only an app in `/Applications` uses real calendars. For that, you need your own Google project with the Calendar API and the People API, and an OAuth client for a desktop app. Save its file as `~/Library/Application Support/Dcalendar/google-client.json` and never share it.

## Problems and ideas

I don't take pull requests (a good detailed issue is the new equivalent of a pull request). Leave out private details, because everybody can read it, and report security problems [in private](https://github.com/amin3mej/dcalendar/security/advisories/new).

## License

[MIT](LICENSE.txt). The app contains parts of Blood, which has the MIT license too.
