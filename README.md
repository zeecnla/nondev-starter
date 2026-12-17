# nondev-starter

**You built an app with AI. Do you know what you built?**

nondev-starter is a free set of Claude skills. They write and maintain five plain-English documents about your app, for people who aren't developers. You'll understand what you own. When you eventually hire a developer, they can see the whole app from start to finish on day one, instead of billing you for a week of figuring it out.

## The five documents
They're saved in your project at `docs/nondev/`.

| Doc | The question it answers |
|---|---|
| **App map** | What does my app do? What does it connect to (payments, email, database, AI, other apps)? **What stops working if one of them goes down?** |
| **Run from zero** | My laptop died. How do I get my app running and deployed again, step by step? |
| **Incident log** | What broke before, when, why, and how was it fixed? |
| **Decision log** | When and why was each feature added, changed or removed? It's your git history, translated into reasons. |
| **Security audit** | Who can see or change what? Are my keys safe? Are my endpoints protected? Ranked findings with plain-English fixes, plus questions to ask a developer. |

## Rules the skills follow
- **Plain English.** Jargon is explained the first time it's used.
- **Never writes your secrets.** Only the *names* of your keys appear, never the values.
- **Shows its evidence.** Every claim points to a file, so a developer can check it.
- **Admits what it doesn't know.** Anything it can't verify is marked "Not confirmed".
- **Only writes docs.** It never changes your app's code. The security audit reports problems; it doesn't silently "fix" them.

## Use it
Add nondev-starter from the Claude plugin directory, open your app's folder in Claude Code, and say:

> **Document my app.**

That runs `nondev-setup`, which writes all five docs. After that, just talk normally:

| Say… | What happens |
|---|---|
| "What does my app connect to?" | Updates the app map |
| "My laptop died, how do I set this up again?" | Updates the run-from-zero guide |
| "Log this bug" (right after a fix) | Adds an incident entry |
| "Write down why we added this" | Adds a decision entry |
| "Is my app secure?" | Runs a fresh security audit |
| "Sync the docs" | Updates only the docs your recent changes affect |

## Staying in sync
On first setup, Claude offers to add a short "Owner docs" note to your project's instructions for Claude. The note asks Claude to check at the end of each change whether a doc needs updating, and to update only the ones that do. You can also say "sync the docs" at any time.

## What this plugin does, reads and sends
- **Nothing leaves your computer because of this plugin.** It contacts no servers and collects no data or analytics. Claude reads your project the way it normally does in your session.
- **The skills are instructions only.** When you use them, Claude reads your project files and git history and writes Markdown files to `docs/nondev/`. If you agree, it also adds the short note described above. The security audit may use your project's own dependency vulnerability check, if your tools have one. That check compares your package list against a public vulnerability database.
- **No scripts or programs.** The plugin is only Markdown instructions, templates and an icon.

## Important
The security audit is an AI-assisted review, **not a professional penetration test**. Use it to find the obvious problems and to ask better questions. Before you handle payments, health data or other sensitive data at scale, have a qualified person review it.

## License
MIT
