# Security audit checklist

## Severity scale
- 🔴 **Critical**: an outsider can do serious damage now, with no special skill. Examples: they can read or change other users' data, the admin area is open, a live secret key is public, or payments can be faked.
- 🟠 **High**: it's likely to be exploited, or it would be serious under realistic conditions. Examples: no rate limit on login or signup, unverified webhooks, a secret committed in git history.
- 🟡 **Medium**: it needs some effort or unusual conditions, or it weakens other defenses. Examples: verbose errors leak internals, no input validation on a public form, outdated packages with known moderate issues.
- 🔵 **Low**: hardening or hygiene. Examples: missing security headers, overly broad CORS on a read-only public API.

Grade: **A** means no 🔴 or 🟠 and few 🟡 · **B** means no 🔴, at most 1 🟠 · **C** means several 🟠 · **D** means any 🔴 · **F** means multiple 🔴 or a live key exposed.

## 1. Authentication (who are you?)
- Which login system is used (Supabase Auth, Clerk, Auth0, NextAuth, Firebase, or custom)? A custom one means look harder at password hashing (bcrypt/argon2, never plain or md5/sha1), reset tokens and session expiry.
- Is the session checked **on the server**, not just hidden in the UI? A button hidden in React protects nothing.
- `middleware.ts` or route guards: does the matcher actually cover every protected path? Look for gaps.
- Is there rate limiting or a lockout on login, signup, password reset and OTP?

## 2. Authorization (are you allowed to touch this?)
- For every read, update or delete endpoint that takes an ID: does the query also filter by the current user or organization? If not, that's 🔴 (IDOR).
- Are roles checked on the server for admin actions? Where is the role stored? If the user can edit their own role (for example in profile metadata they control), that's 🔴.
- Are server actions or API routes callable directly, even if no page links to them? They usually are, so they need their own checks.

## 3. Database access rules
- **Supabase:**
  - Is RLS enabled on **every** table in `public`? Check the policies in the migrations: `using (true)` on sensitive tables is 🔴.
  - Is the `service_role` key used only on the server? If it's in client code or any `NEXT_PUBLIC_`/`VITE_` variable, that's 🔴.
  - If there are no migrations in the repo, mark it "Needs a human to verify in the Supabase dashboard → Authentication → Policies."
- **Firebase:** check `firestore.rules` and `storage.rules`. `allow read, write: if true` is 🔴.
- **Raw SQL:** string-built queries with user input are 🔴 (SQL injection). Parameterized or ORM queries are fine.

## 4. Secrets and keys
- Search for hard-coded keys in the formats of common providers: Stripe secret keys, AWS access keys, Google API keys, GitHub and Slack tokens, private key blocks, JSON web tokens, database addresses with a password in them, and any variable named like an API key that's set to a literal value.
- Look for environment variables the framework exposes to the browser (most frameworks mark these with a public prefix). Each must be safe to be public. Publishable or anon keys are OK; secret keys are 🔴.
- Local environment files committed now or anywhere in **git history**. A secret that's in history stays leaked even after deletion, so it needs rotation (🟠, or 🔴 if live).
- Does the git ignore file cover local environment files?

## 5. Payments and webhooks
- Are prices and amounts set on the **server**, never trusted from the browser?
- Are webhook signatures verified (`stripe.webhooks.constructEvent`, Svix, HMAC compare)? An unverified webhook that grants access or marks something paid is 🔴.
- Is the webhook idempotent? Does a replayed event double-credit?

## 6. Input and output
- Is input validated on the server (zod, yup, pydantic or manual checks), with sizes limited?
- XSS: look for `dangerouslySetInnerHTML`, `v-html`, `innerHTML` and `|safe` with user content.
- File uploads: are the type and size checked? Is storage private by default? Are filenames sanitized?
- SSRF: does the server fetch a URL the user supplies?
- Do error messages return stack traces or SQL to users?

## 7. Network and browser
- CORS: is `Access-Control-Allow-Origin: *` set on endpoints that use cookies or auth? That's 🟠.
- Is HTTPS enforced? Hosting usually handles this. Are cookies `HttpOnly`, `Secure` and `SameSite`?
- Security headers (CSP, frame-ancestors) are 🔵 unless there's a specific risk.
- Rate limiting on expensive or public endpoints (AI calls, email sending, search). Without it, an attacker can run up the bill. That's 🟠 for paid APIs.
- **In-memory** rate limiters reset on every deploy and aren't shared across serverless instances. Note it as weak (🟡).

## 8. Data protection
- What personal data is stored (emails, addresses, payment info, health or financial data)? Where is it stored, and is it encrypted at rest? Hosted databases usually are: mark it "Needs a human to verify."
- Is personal data written to logs or analytics?
- Are card numbers ever touched directly? They should go only through Stripe or a similar processor. Storing them is 🔴.
- Are backups configured, and does anyone know how to restore? Usually "Needs a human to verify."
- Can users delete their data, if the app serves CA/EU users (CCPA/GDPR)? Note it; don't give a legal verdict.

## 9. Dependencies
- Use the project's own dependency vulnerability check if its tools already have one. Summarize the counts by severity and name the critical ones. If none is available, say "Not run".
- Are there very old framework versions, or packages abandoned for 3+ years?

## 10. Admin and operations
- Admin pages and routes: where are they, and how are they protected?
- Debug or test endpoints left enabled (`/api/test`, `/api/debug`, seed routes)?
- Who has access to the hosting, database and payment dashboards? Usually "Needs a human to verify", so list it as a question.
- Is 2FA on those accounts? Ask the owner.
