---
name: run-from-zero
description: Write or update docs/nondev/run-from-zero.md, a step-by-step checklist for getting an app running on a brand-new computer and deployed, with a "you know it worked when…" check after every step. Use when someone asks "how do I run my app", "set up on a new laptop", "my computer died, how do I get my app back", "how does a new developer start", "how do I deploy", or "what tools do I need".
---

# run-from-zero: rebuild the app on a brand-new computer

Imagine the owner's laptop was stolen this morning. Write the checklist that gets them from a blank computer to the app running locally and deployed again.

## Gather facts from the repo (don't guess versions)
- **Language and runtime version:** look for version pin files, the engines field in the dependency list, and the runtime version in any container or hosting config. If nothing pins a version, write "Not pinned — current setup uses X" and note the risk.
- **Package manager:** the lock file in the repo tells you which one the project uses. Use the same one in every step.
- **Scripts:** the project's named scripts or task files give you the commands for running, building, testing and starting the app.
- **Required configuration:** every environment variable name the code reads. For each one, say where the owner gets the value (which dashboard, which page) and whether the app breaks without it.
- **Database:** migrations, seed scripts, and whether a local database or a hosted one is needed.
- **Deploy:** the hosting config and any automated build or test config. Note whether a push to the main branch deploys automatically.
- **Other assets:** files that aren't in git but are needed, such as data files, uploaded media or certificates.

Read the repo only. Don't set up or change anything on the computer while writing this doc.

## Output
Use `template.md`. Write to `docs/nondev/run-from-zero.md`.
- Number every step.
- Give each step the project's exact command, taken from the repo, in a code block, plus one plain line saying what it does.
- End each step with **"✅ It worked if…"**, something the owner can see on screen.
- Cover Windows and Mac where the steps differ.
- End with "**Can't be recovered from the code**": the accounts, domains, API keys, database data and uploaded files that live elsewhere. Say where each one lives and how it's backed up, or "Not confirmed".

## Golden rules
Write for a non-coder and explain jargon once. Never write secret values, only variable names. Cite a file path for each claim. Mark anything you couldn't verify as "Not confirmed: …". Start with `Last updated: YYYY-MM-DD · commit <sha>`. Change docs only, never app code.
