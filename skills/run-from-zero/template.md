# Run from zero: <App name>

Last updated: YYYY-MM-DD · commit <sha>

Time needed: about <N> minutes. You need: <a GitHub login / the .env values / etc.>

## 1. Install the tools
| Tool | Version | Why | Get it |
|---|---|---|---|
| <Node.js> | <22.x (from `.nvmrc`)> | <runs the app> | <https://nodejs.org> |
| Git | any recent | downloads the code | https://git-scm.com |

✅ It worked if `node --version` prints `v22…`.

## 2. Get the code
```sh
git clone <repo URL> && cd <folder>
```
✅ It worked if you see a folder with `package.json` inside.

## 3. Install the app's packages
```sh
<npm install>
```
✅ It worked if it finishes without red `ERR!` lines.

## 4. Fill in the settings (.env)
Copy `.env.example` to `.env.local` and fill in each value. **Never share this file or commit it to git.**

| Setting | What it is | Where to get it | Required? |
|---|---|---|---|
| `<NAME>` | <plain words> | <dashboard → page> | <Yes / only for X> |

## 5. Set up the database
<steps, or "This app has no database.">

## 6. Run it
```sh
<npm run dev>
```
✅ It worked if <http://localhost:3000> shows <what>.

## 7. Run the tests
```sh
<npm test>
```
✅ It worked if <N passed, 0 failed>.

## 8. Deploy
<How deploys happen (for example, a push to `main` deploys on Vercel), and how to deploy by hand.>

## Can't be recovered from the code
| What | Where it lives | Backed up? |
|---|---|---|
| <Customer data> | <Supabase project X> | <Not confirmed> |
| <Domain> | <registrar> | n/a — keep the login |
