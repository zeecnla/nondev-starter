---
name: nondev-setup
description: First-time setup of plain-English owner docs for an app built with AI. Creates docs/nondev/ with an app map, a run-from-zero setup guide, an incident (breaking bug) log, a decision log, and a security audit, plus an index. Use when someone says "document my app", "I don't understand what I built", "explain my app", "get my app ready for a developer to look at", "set up nondev docs", or when docs/nondev/ does not exist yet and the user asks about any of those five topics.
---

# nondev-setup: write all five owner docs

The person you're helping probably isn't a developer. They built or paid for an app with AI help, and now they need to understand what they own. Your job is to read the codebase and write five short documents they can actually read. A developer they hire later should be able to verify every claim in them.

## Steps

1. **Check for existing docs.** If `docs/nondev/` already exists, stop. Use the `nondev-sync` skill instead, and don't overwrite anything.
2. **Learn the project** (read only, change nothing):
   - Read the README, the package manifests (`package.json`, `requirements.txt`, `pyproject.toml`, `Gemfile`, `go.mod` and so on) and the lockfile names.
   - Read the framework config, `.env.example` or any `.env*` file (variable **names** only), deploy config (`vercel.json`, `netlify.toml`, `Dockerfile`, `fly.toml`, `render.yaml`, `supabase/`, `firebase.json`) and CI files.
   - Find the routes and pages, API handlers, database schema and migrations, auth setup, and any outgoing calls (`fetch(`, SDK clients, webhook handlers).
   - Read the git history with `git log --oneline --date=short --format="%h %ad %s"` (all of it if it's short).
3. **Write the docs** by following each skill's instructions, in this order:
   - `app-map`, which writes `docs/nondev/app-map.md`.
   - `run-from-zero`, which writes `docs/nondev/run-from-zero.md`.
   - `decision-log`, which writes `docs/nondev/decision-log.md` and backfills it from git history.
   - `incident-log`, which writes `docs/nondev/incident-log.md` and backfills it from git history.
   - `security-audit`, which writes `docs/nondev/security-audit.md`.

   Each skill has a `template.md` next to its SKILL.md. Use it for the structure.
4. **Write `docs/nondev/README.md`**, the index. It holds:
   - One line per doc, saying what the doc answers. For example: "App map: what does my app depend on, and what breaks if something goes down?"
   - A "How to keep these current" note: say "sync the docs" after changes (the `nondev-sync` skill).
   - The standard header (see Golden rules).
5. **Report back in plain English:**
   - The 3 most important things you learned about their app.
   - The top security findings, with their severity.
   - Anything you couldn't confirm and need them to tell you, such as who owns the hosting account or the monthly costs.
   - Offer to fill in those gaps now.

**Offer the sync note.** Ask whether to add this section to the project's `CLAUDE.md` (create the file if missing). Add it only if they say yes, and add it only once:

```markdown
## Owner docs (docs/nondev/)
After finishing a change, check whether it fixed a bug users saw, added/changed/removed a feature or service, changed setup or deploy steps, or touched endpoints, auth, keys, payments or dependencies. If so, use the nondev-sync skill to update only the affected docs in docs/nondev/. If not, don't mention the docs.
```

Don't commit unless the user asks. Tell them the docs are in `docs/nondev/`.

## Golden rules (they apply to every nondev doc)

- **Write for someone who has never coded.** Use short sentences. Explain a technical term the first time it appears, in parentheses. For example: "webhook (a message another service sends your app when something happens)".
- **Never write a secret.** Use environment variable *names* only, like `STRIPE_SECRET_KEY`, and never their values. If you see something that looks like a real key, token, password or private URL in the code, don't copy it. Report it in the security audit as "a secret is written in file X" without quoting it.
- **Cite your evidence.** Back each factual claim with a file path, for example `(app/api/checkout/route.ts)`. Use a commit hash for history claims.
- **Don't guess.** If you can't confirm something from the code, write "Not confirmed: <what to check, and where>". The owner should be able to trust every unmarked sentence.
- **Keep it short.** Prefer tables and checklists to paragraphs. A doc the owner never reads is useless.
- **Use the standard header.** Put this as the first line under the title:
  `Last updated: YYYY-MM-DD · commit <short sha from git rev-parse --short HEAD, or "uncommitted">`
- **Docs only.** These skills never change app code, config or data. The security audit reports problems; it doesn't fix them unless the user separately asks.
- **Work on any stack.** That includes Next.js, React, Vue, Python, Rails, Supabase, Firebase, and no-code exports. Detect the stack from the files instead of assuming one.
