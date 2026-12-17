---
name: nondev-sync
description: Bring the docs/nondev/ owner docs (app map, run-from-zero guide, incident log, decision log, security audit) up to date with recent code changes, touching only the docs the changes affect. Use when the nondev reminder hook fires, after finishing a feature or bug fix, when someone says "update my docs", "sync the docs", "are my docs current", or at the end of a work session that changed code.
---

# nondev-sync: keep the owner docs current

Most changes need no doc update, and that's fine. Your job is to decide quickly, update only what changed, and never pad the docs.

## Steps
1. **If `docs/nondev/` doesn't exist**, offer to run `nondev-setup` instead and stop.
2. **Find what changed.**
   - Read the `commit <sha>` in the header of `docs/nondev/README.md` (or any doc in the folder).
   - Run `git log --oneline <sha>..HEAD` and `git diff --stat <sha>` to see the committed changes since then, and `git status --short` for uncommitted ones.
   - Also use what happened in this conversation; it's the best source for *why*.
3. **Decide per doc**, using the table below. Update only the docs whose trigger fired.

| If the change… | Update |
|---|---|
| Fixed something that was broken for users | `incident-log.md` (new entry at top) |
| Added, changed or removed a feature, service, pricing or access rule | `decision-log.md` (new entry at top) |
| Added or removed an outside service, env var, webhook or integration, or changed what happens when one fails | `app-map.md` |
| Changed install steps, runtime version, scripts, env vars, database setup or deploy | `run-from-zero.md` |
| Added or changed an endpoint, page, auth, roles, database rules, secrets, payments, uploads or dependencies | `security-audit.md`. Re-check the affected areas with that skill's checklist. Update the inventory, add or close findings, and re-grade. If it's been more than 90 days or 50 commits since the last full audit, say so and offer a full re-audit. |
| Only styling, copy, refactors, tests, or docs | No content changes. Still update the header line in `docs/nondev/README.md` to today and the current commit, so the reminder hook knows the docs were checked. Say "Docs are still accurate" in one line. |

4. **Edit in place.** Follow each doc's skill (`app-map`, `run-from-zero`, `incident-log`, `decision-log`, `security-audit`) and its `template.md`.
   - Keep anything the owner wrote by hand.
   - Update the `Last updated: YYYY-MM-DD · commit <sha>` header on each doc you touched, and on `README.md`.
5. **Ask the owner for the *why* when you need it.** For a decision-log entry where the reason isn't clear from the conversation, ask one short question. If they don't know or don't answer, write "Reason not recorded".
6. **Report in one or two lines.** Example: "Updated the decision log (added 'Stripe checkout') and the security audit (new webhook endpoint is verified ✅)." Or: "No doc changes needed."

Don't commit unless the user asks.

## Golden rules
Write for a non-coder and explain jargon once. Never write secret values. Cite file paths and commits. Mark anything you couldn't verify as "Not confirmed: …". Change docs only, never app code.
