---
name: security-audit
description: Run a read-only security audit of an app and write docs/nondev/security-audit.md in plain English, covering every endpoint and page, who can see or edit what, roles, database access rules, secrets and API keys, payments and webhooks, encryption, input handling, and vulnerable packages, with findings ranked by severity and questions to ask a developer. Use when someone asks "is my app secure", "can people see other users' data", "are my keys safe", "audit my app", "check my endpoints", "who has access to what", or before launching or taking payments.
---

# security-audit: is the app safe, in plain English

The owner can't judge code, so they are trusting you. Be thorough and honest. Never sound reassuring without evidence.

## Hard rules
- **Read only.** Don't modify code, config, data or settings. Don't run anything that writes, deploys, sends network traffic to production, or tries to exploit something. Running `npm audit` or `pip-audit` locally is fine if it's available.
- **Never print a secret.** If you find one, describe where it is (file and line) and what kind it is, for example "a Stripe live secret key". Don't copy any part of it, not even a prefix longer than the service's public prefix, such as `sk_live_`.
- **Label how you know each thing.** Every finding says either **Checked in code** or **Needs a human to verify**. Examples of things a human must verify: dashboard settings, Supabase RLS when no migrations are in the repo, hosting environment variables, backups.
- **Don't inflate or deflate severity.** Use the scale in `references/checklist.md`. If you're not sure something is a problem, say "Possible issue" and explain what would confirm it.

## Process
1. **Inventory every entry point.** List every page, API route, server action, webhook, cron job, edge function and database function. For each one, record its path, what it does, whether it's public or needs login, which role it needs, and the file. Use the framework conventions:
   - Next.js: `app/**/route.ts`, `pages/api/**`, `"use server"`, `middleware.ts`.
   - Express/Fastify: `app.get/post`.
   - Python: FastAPI decorators, Flask routes, Django `urls.py`.
   - Supabase: `supabase/functions`, SQL `create function`.
   - Firebase: `functions/`, `firestore.rules`.
2. **Map access.** Work out:
   - The roles that exist, and how a user gets one.
   - Who can read, create, edit and delete each kind of data.
   - Whether every non-public entry point checks *both* "is logged in" *and* "is allowed to touch **this** record" (the IDOR check: can user A change the ID in the URL and see user B's data?).
3. **Walk the full checklist** in `references/checklist.md`. Each section has what to look for and how to grade it.
4. **Write the report** using `template.md`, to `docs/nondev/security-audit.md`:
   - An overall grade, from A (solid) to F (don't launch), with a one-sentence reason.
   - The findings table, sorted 🔴 Critical, 🟠 High, 🟡 Medium, 🔵 Low.
   - Each finding gives:
     - What the risk is, in plain words.
     - What could actually happen, as a concrete story ("Anyone could…").
     - Where it is (the file).
     - How to fix it, at a high level.
     - Whether it was checked in code or needs a human to verify.
   - The entry-point inventory table and the access matrix (roles × data, with read/edit/delete).
   - **What's done well.** This matters; owners need to know what not to break.
   - **Questions to ask a developer.** Give 5–10 specific questions this audit couldn't answer.
   - The audit stamp: `Audited at commit <sha> on YYYY-MM-DD. This is an AI-assisted review, not a professional penetration test.`
5. **Tell the owner about any 🔴 Critical findings directly in chat**, with the one action to take first. Leaked live keys mean "rotate the key in <dashboard> now". Offer to fix the issues, but only after they say yes, and only as a separate task.

## Golden rules
Write for a non-coder and explain jargon once. Never write secret values. Cite a file path for each claim. Mark anything you couldn't verify. Start with `Last updated: YYYY-MM-DD · commit <sha>`.
