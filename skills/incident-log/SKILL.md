---
name: incident-log
description: Add to or create docs/nondev/incident-log.md, a history of breaking bugs that records when each happened, what users saw, what broke, why, how it was fixed, and how to spot it again. Use right after fixing a bug that broke something for users, when someone says "log this bug", "write down what just broke", "remember this outage", "has this happened before", or when first setting up nondev docs (backfill from git history).
---

# incident-log: breaking bugs and how they were fixed

This log is the app's memory of what went wrong. When something breaks again, the owner or their developer checks it first.

## Which bugs belong here
Log a bug when users or the owner **noticed something broken**: an error page, a payment failing, data lost or wrong, emails not sent, the site down, or a security issue. Don't log typos or bugs caught before release, unless the owner asks.

## Adding an entry (the usual case: you just fixed something)
Add the new entry at the **top** of the list, using the entry format from `template.md`. Fill it in from this conversation and the fix:
- **Date** it started (if known) and the date it was fixed.
- **What users saw**, in their words. For example: "Checkout button spun forever."
- **What broke:** the part of the app, with file paths.
- **Why** (root cause), in plain English. Explain it to a smart 12-year-old.
- **The fix**, with file paths and the commit hash (or "uncommitted" if not committed yet).
- **How to tell if it happens again:** the symptom, the log line, or the dashboard to check.
- **Prevention:** the test, alert or guard that was added, or "None yet". If it's "None yet", suggest one.
- **Severity:** 🔴 down/data loss, 🟠 major feature broken, or 🟡 minor/workaround exists.

If the cause isn't certain, say so. "Likely cause" is fine; a confident wrong answer is not.

## Backfill (first setup only)
1. Read the git history (short hash, date and message of each commit) and pick out commits whose message suggests a fix to something that was live. Look for words like fix, bug, hotfix, revert, broken, crash, error, urgent, patch, "doesn't work" and oops.
2. Group commits that fixed the same problem into one entry.
3. For each entry, read what the commit changed (the files first, then the relevant lines) to write what broke and the fix.
4. Mark every backfilled entry with **(reconstructed from git history)** and leave "What users saw" as "Not confirmed" unless the commit message says.
5. Keep it to the 15 most significant entries. If there's no clear incident, write one line: "No breaking bugs found in history as of <date>."

## Golden rules
Write for a non-coder and explain jargon once. Never write secret values. If a secret leaked as part of the incident, write "a key was exposed — it must be rotated" and never the key itself. Cite file paths and commits. Mark anything you couldn't verify as "Not confirmed: …". Update the `Last updated: YYYY-MM-DD · commit <sha>` header. Change docs only, never app code.
