---
name: decision-log
description: Add to or create docs/nondev/decision-log.md, a plain-English history of when and why each feature was added, changed, or removed, including the alternatives considered. Use after adding, changing, or removing a feature, when someone says "log this decision", "why did we build it this way", "why was this removed", "write down what we decided", or when first setting up nondev docs (backfill from git history).
---

# decision-log: why the app is the way it is

Git records *what* changed. This log records *why*, in words the owner and a future developer can follow. It is the app's story, told one feature decision at a time.

## Which decisions belong here
A decision belongs here when someone later might ask "why is it like this?". Examples:
- A feature added, changed or removed.
- A service chosen or swapped, such as "chose Supabase over Firebase".
- A pricing or access rule.
- A deliberate limitation, such as "we don't store users' data".
- A data source chosen.

Don't log routine refactors, dependency bumps or styling tweaks unless they changed what users get.

## Adding an entry (the usual case: you just made a decision)
Add it at the **top**, using the entry format in `template.md`:
- **Date**
- **Type:** ➕ Added / ✏️ Changed / ➖ Removed / 🔀 Switched
- **Decision**, in one sentence.
- **Why:** the owner's reason. Use their words from this conversation when you can. If the reason wasn't stated, ask the owner, or write "Reason not recorded".
- **Alternatives considered**, and why they lost. Write "None discussed" if there were none.
- **Who decided:** the owner, a developer, or "AI suggestion accepted by owner".
- **What it affects:** pages, services and files.
- **Commits:** the hashes, or "uncommitted".
- **Revisit if:** the condition that would make this worth reconsidering. Optional, but valuable. For example: "Revisit if we pass 1,000 users/month (free tier limit)."

## Backfill (first setup only)
1. Read the git history from oldest to newest: each commit's short hash, date and message.
2. Group commits into **features**, not one entry per commit. Each group should be something a customer would recognize, like "Added parcel search" or "Added printable PDF packets".
3. Look at which files key commits changed, to name the affected parts of the app.
4. The *why* is usually missing from git. Mark it "Reason not recorded (reconstructed from git history)" unless the commit message, the README or the code comments say why.
5. If the history is a single "initial commit" or empty, build the entries from the app's current features. Date them with today's date and mark them "Existed at first documentation".

## Golden rules
Write for a non-coder and explain jargon once. Never write secret values. Cite file paths and commits. Mark anything you couldn't verify as "Not confirmed: …". Update the `Last updated: YYYY-MM-DD · commit <sha>` header. Change docs only, never app code.
