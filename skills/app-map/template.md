# App map: <App name>

Last updated: YYYY-MM-DD · commit <sha>

## What it does
<1–3 sentences a customer would understand.>

**Who uses it:** <customers / staff / admins / the public>
**Where it lives:** <URL, or "Not confirmed"> · **Built with:** <framework, in plain words>

## Connections
| Service | What it's for | Secret and config names it needs (names only) | If it goes down… | Fails gracefully? | Account owner | Cost/month |
|---|---|---|---|---|---|---|
| <e.g. Stripe> | <takes card payments> | `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET` | <checkout shows an error; orders stop> | <No — `app/api/checkout/route.ts` throws> | <owner fills in> | <owner fills in> |

## Diagram
```mermaid
flowchart LR
  user([Customer's browser]) --> app[Your app]
  app --> svc1[(Service 1)]
```

## Single points of failure
- <Service>: if it's down, <the whole app / logins / payments> stop. <What, if anything, softens it.>

## Keep a login for
- [ ] <Hosting dashboard>
- [ ] <Domain registrar>
- [ ] <Each paid service above>

## Not confirmed
- <Anything you couldn't verify from the code, and where to check.>
