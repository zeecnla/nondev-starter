---
name: app-map
description: Write or update docs/nondev/app-map.md, a one-page map of what an app does, every outside service it connects to (payments, email, database, login, AI, APIs, hosting, other apps), and what stops working if each one goes down. Use when someone asks "what does my app connect to", "what services do I pay for", "what happens if Stripe/Supabase/OpenAI goes down", "what are my app's dependencies", or "give me a one-pager of my app".
---

# app-map: the one-page map of the app

The goal is a single page that the owner can read in 3 minutes. Afterwards they should know what the app does, what it relies on, and what breaks when one of those things fails.

## How to find the connections
Read the code; don't rely on the README alone.
- **Environment variable names:** collect them from any example environment file, local environment files (names only, never values), and every place the code reads an environment variable. Each one usually points to a service.
- **Service libraries in the dependency list:** for example libraries for payments (Stripe), databases and auth (Supabase, Firebase, Prisma, Redis), email and SMS (Resend, SendGrid, Twilio), AI providers, cloud storage, analytics and error tracking, and login providers.
- **Raw outgoing calls:** find every place the code calls a web address directly: hard-coded URLs, map tiles, public data APIs, CDNs and fonts.
- **Incoming calls:** webhook routes, cron jobs and scheduled functions.
- **Hosting and DNS:** check deploy config files. If there are none, write "Not confirmed".
- **Static files the app depends on:** PDFs, datasets and fonts that came from somewhere else and may need refreshing.

## What to write for each connection
For each connection, ask: "If this service is down for an hour, what does a user see?" Trace it through the code. For example, "The checkout page shows an error; existing users can still log in." Say whether the app **fails gracefully** (shows a friendly message or uses a fallback) or **breaks** (a blank page, an error, or lost data), and cite the file that shows it.

## Output
Use `template.md` in this folder. Write to `docs/nondev/app-map.md`. If the file already exists, update the rows that changed and keep anything the owner wrote by hand, such as account owners and costs.

The doc should include:
- What the app does, in 3 sentences or fewer.
- Who uses it.
- The connections table.
- A Mermaid diagram (`flowchart LR`, with the app in the middle and each service as a node).
- The **single points of failure**: any service whose outage takes down the whole app.
- A list of what the owner should keep a login for.

## Golden rules
Write for a non-coder and explain jargon once. Never write secret values, only env var names. Cite a file path for each claim. Mark anything you couldn't verify as "Not confirmed: …". Start with `Last updated: YYYY-MM-DD · commit <sha>`. Change docs only, never app code.
