# Dcalendar

A simple calendar for one person, written in [Blood](https://github.com/anomalyco/blood). Read these before you change anything:

- [GOALS.md](GOALS.md): what belongs in the app
- [DESIGN.md](DESIGN.md): how it looks and behaves, with the chosen screens in `design/`
- [DONE.md](DONE.md): what must be true before a merge
- [PLAN.md](PLAN.md): what comes next

## Commands
```sh
export PATH="$HOME/.blood/bin:$PATH"
scripts/check          # types, lint, tests, build, and a picture of the real app
.build/dcalendar             # open the app (only when the owner wants to see it)
.build/dcalendar --sample    # the sample week; `--sample busy|panel|start|waiting|offline|unloaded|signed-out` shows other states
scripts/app            # build .build/Dcalendar.app, with the icon and the number in the Dock
```

## Map
- `main.blood`: window, main loop, and everything outside the window: clock, browser, and the three workers
- `state.blood`: what the app knows, and what each message changes
- `week.blood`: the week view
- `panel.blood`: accounts and calendars at the left, and the line for problems
- `google.blood`: reads calendars and events
- `signin.blood`: Google sign-in in the browser
- `keychain.blood`: the saved logins
- `theme.blood`: every color, and how a Google color becomes one of ours
- `sample.blood`: the sample week from the design, and harder cases
- `fake.blood`: the fake Google, logins, files, clock and browser behind `.build/dcalendar --headless-daemon <folder> <port>`, which opens no window
- `e2e_tests.blood`: starts the built app with those fakes, and clicks and reads it from outside
- `scripts/rules.blood`: fails on comments, long files and colors outside `theme.blood`
- `scripts/toolchain`: installs the pinned Blood for CI. A new version needs its hashes there
- `icon/`: the icon in Swift. `draw.swift` draws it, `dock.swift` is the plug-in that shows today's number in the Dock

## Rules
- Use the `ponytail` skill for every change and `ponytail-review` for every review.
- Work on a branch. One task, one branch, then merge into `main`.
- Check the look with `--headless-render`. Do not take over the owner's screen, mouse or keyboard.
- Pictures, tests and commits use sample data only. Never real events, names or accounts.
- No color outside `theme.blood`. No file over 800 lines.
- A visible change and its new comparison with the design belong in the same branch.
- Blood is pinned in `workspace.blood`. It is pre-alpha and breaks between versions, so upgrade it only as its own task.
- When Blood lacks something, write a one-line comment that says so. Report a clear bug to the owner, do not post it.
- `grep -rn shortcut: *.blood` lists what is unfinished on purpose.
