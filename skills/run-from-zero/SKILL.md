---
name: run-from-zero
description: Write or update docs/nondev/run-from-zero.md, a step-by-step checklist for getting an app running on a brand-new computer and deploying it, with a "you know it worked when…" check after every step. Use when someone asks "how do I run my app", "set up on a new laptop", "my computer died, how do I get my app back", "how does a new developer start", "how do I deploy", or "what do I need to install".
---

# run-from-zero: rebuild the app on a brand-new computer

Imagine the owner's laptop was stolen this morning. Write the checklist that gets them from a blank computer to the app running locally and deployed again.

## Gather facts from the repo (don't guess versions)
- **Language and runtime version:** check `.nvmrc`, `.node-version`, `engines` in package.json, `.python-version`, `pyproject.toml`, `runtime.txt` and `Dockerfile`. If nothing pins a version, write "Not pinned — current setup uses X" and note the risk.
- **Package manager:** go by the lockfile (`package-lock.json` means npm, `pnpm-lock.yaml` pnpm, `yarn.lock` yarn, `bun.lockb` bun, `poetry.lock` poetry, `uv.lock` uv).
- **Scripts:** the `scripts` section in package.json, a Makefile, a Procfile, or similar. These give you the dev, build, test and start commands.
- **Required settings:** every env var name the code reads. For each one, say where to get it (which dashboard, which page) and whether the app breaks without it.
- **Database:** migrations, seed scripts, and whether a local database or a hosted one (Supabase or similar) is needed.
- **Deploy:** the hosting config and CI. Note whether a push to the main branch deploys automatically.
- **Other assets:** files that aren't in git but are needed, such as downloaded data, uploaded media or certificates.

If you're allowed to run commands, you may run *read-only* checks like `node --version` to confirm what's in use now. Don't install anything.

## Output
Use `template.md`. Write to `docs/nondev/run-from-zero.md`.
- Number every step.
- Give each step the exact command in a code block and one plain line saying what it does.
- End each step with **"✅ It worked if…"**, something the owner can see on screen.
- Cover Windows and Mac where the commands differ.
- End with "**Can't be recovered from the code**": the accounts, domains, API keys, database data and uploaded files that live elsewhere. Say where each one lives and how it's backed up, or say "Not confirmed" if you don't know.

## Golden rules
Write for a non-coder and explain jargon once. Never write secret values, only env var names. Cite a file path for each claim. Mark anything you couldn't verify as "Not confirmed: …". Start with `Last updated: YYYY-MM-DD · commit <sha>`. Change docs only, never app code.
