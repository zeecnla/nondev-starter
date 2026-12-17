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

See [`examples/parcelcheck/`](examples/parcelcheck/) for all five, generated for a real app.

## Rules the skills follow
- **Plain English.** Jargon is explained the first time it's used.
- **Never writes your secrets.** Only the *names* of your keys appear, never the values.
- **Shows its evidence.** Every claim points to a file, so a developer can check it.
- **Admits what it doesn't know.** Anything it can't verify is marked "Not confirmed".
- **Only writes docs.** It never changes your app's code. The security audit reports problems; it doesn't silently "fix" them.

## Install (Claude Code)
```
/plugin marketplace add zeecnla/nondev-starter
/plugin install nondev-starter@nondev
```
To try it from a local folder instead: `claude --plugin-dir /path/to/nondev-starter`

## Use it
Open your app's folder in Claude Code and say:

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

## Staying in sync automatically
The plugin includes a **gentle reminder hook**. When Claude finishes a session that changed code but not the docs, it reminds Claude to check whether the docs need updating. This happens **once per session**. If nothing relevant changed, Claude just says "Docs are still accurate" and stops. At the start of a session, Claude is told if the docs are behind. The hook stays silent in projects without `docs/nondev/`.

The hooks need `git` and a POSIX shell. On Windows, Claude Code uses Git Bash, which comes with Git for Windows.

## Codex and other AI tools
The skills use the open Agent Skills format (a `SKILL.md` per folder), so they work outside Claude Code too:
- **Codex:** copy the folders in `skills/` into `.agents/skills/` in your project, or `~/.codex/skills/` for all projects.
- **Any agent:** copy [`for-other-agents/AGENTS.md`](for-other-agents/AGENTS.md) into the root of your project (or append it to your existing `AGENTS.md`).

The reminder hooks are Claude Code only. Elsewhere, ask the agent to "sync the docs" after changes.

## What this plugin runs, reads and sends
- **Nothing leaves your computer because of this plugin.** It contacts no servers and collects no data or analytics. Claude reads your project the way it normally does in your session.
- **Skills** are instructions only. When you use them, Claude reads your project files and git history and writes Markdown files to `docs/nondev/`. The security audit may run `npm audit` / `pip-audit` if available. These tools contact their package registry to check for known vulnerabilities.
- **Hooks** run `hooks/docs-reminder.sh` (a short shell script) at session start and when Claude stops. The script:
  - runs read-only `git` commands (`status`, `log`, `rev-list`, `rev-parse`) in your project;
  - writes one small file, `.git/nondev-reminded`, holding the session ID, so it reminds you only once per session;
  - does nothing at all in projects without `docs/nondev/`.

## Important
The security audit is an AI-assisted review, **not a professional penetration test**. Use it to find the obvious problems and to ask better questions. Before you handle payments, health data or other sensitive data at scale, have a qualified person review it.

## License
MIT
