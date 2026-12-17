# Owner docs (nondev-starter)

This project keeps plain-English docs for its non-developer owner in `docs/nondev/`: `app-map.md`, `run-from-zero.md`, `incident-log.md`, `decision-log.md`, `security-audit.md`, and the index `README.md`.

When you finish a change, check whether it:
- fixed a bug users saw → add an entry at the top of `incident-log.md`
- added, changed or removed a feature or service → add an entry at the top of `decision-log.md`, and update `app-map.md` if a service or setting changed
- changed setup, versions, env vars or deploy → update `run-from-zero.md`
- touched endpoints, auth, roles, database rules, keys, payments or dependencies → update `security-audit.md`

Rules for these docs:
- Write for a non-coder. Explain jargon once.
- Never write secret values, only env var names.
- Cite a file path for each claim. Mark anything you couldn't verify as "Not confirmed: …".
- Update the `Last updated: YYYY-MM-DD · commit <sha>` header on each doc you change.
- These docs never justify changing app code on their own.

The full instructions for each doc are in the nondev-starter skills (`skills/*/SKILL.md`).
