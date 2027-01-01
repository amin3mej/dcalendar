# Definition of done

**A task is done when it is merged into `main`.** Not when the code is written, and not when an agent says it works.

## What must be true before a merge
1. The app builds without new warnings, and all tests pass.
2. The agent opened the real app and used the changed part.
3. For a visible change, a screenshot of the real app was compared with the chosen design, in dark and light mode. It uses the sample week (January 4 to 10, 2027, now = Wednesday 10:20), so both pictures show the same thing.
4. Every difference from the design is fixed or listed with a reason.
5. A different model reviewed the change, and its real problems are fixed.
6. A fixed bug has a test that failed before the fix.
7. Tests never touch the owner's real calendars. They use sample data or a separate test calendar without guests.

## Who decides
- **Agents merge on their own:** bug fixes, and work that follows GOALS.md and DESIGN.md.
- **The owner says yes first:** new features, design changes, anything in "Not designed yet", and changes to these three files.
- **Never without the owner:** sending invitations to real people, deleting real events, publishing anything.

## The report
One short message: what changed, the screenshot next to the design, and what is still weak.

## After a correction
When the owner corrects something, the same task also adds a test, or a rule in one of these files, so that it does not happen again.
