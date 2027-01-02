# Definition of done

**A task is done when it is merged into `main`.** Not when the code is written, and not when an agent says it works.

## What must be true before a merge
1. The app builds without new warnings, and all tests pass.
2. The agent tried the changed part with sample data. What only the live app can show is on a short list for the owner to try.
3. For a visible change, a screenshot of the real app was compared with the chosen design, in dark and light mode. It uses the sample week (January 4 to 10, 2027, now = Wednesday 10:20), so both pictures show the same thing.
4. Every difference from the design is fixed or listed with a reason.
5. For now, a fresh Claude Opus thread that did not write the code reviewed the change. Astra is only for design. Small changes of the look that the owner asked for need no review; events, logins, sign-in and updates always get one. At most two reviews per task, and another model only after the owner says yes. A finding is a claim to check, not an order. Real problems are fixed, except edge cases that the owner leaves open.
6. Tests are end-to-end, or integration where that is not possible. No unit tests.
7. A fixed bug has a test that failed before the fix, at the highest level that can show it.
8. Tests never touch the owner's own calendars. They use sample data or the two test accounts, and delete only what they made. Test events may have guests, but only these two accounts.

## Who decides
- **Agents merge on their own:** bug fixes, and agreed features that follow the design. A feature is agreed when it is in goals.md or the owner said yes to it.
- **The owner says yes first:** any other feature, even if a design picture shows it. Also design changes, new screens without an accepted design, risky work (see [AGENTS.md](../AGENTS.md)), and changes to the rules in AGENTS.md (its map and commands are free), goals.md, design.md or this file.
- **Never without the owner:** sending invitations to real people, deleting real events, publishing anything.

When two rules disagree, the one that asks the owner wins.

## The report
One short message: what changed, the screenshot next to the design, open edge cases, and what is still weak.

## After a correction
When the owner corrects something, the same task also adds a test, or a rule in the file where it belongs, so that it does not happen again.
