# Run from zero: <App name>

Last updated: YYYY-MM-DD · commit <sha>

Time needed: about <N> minutes. You need: <a GitHub login / the secret values / etc.>

## 1. Set up the tools
| Tool | Version | Why | Where to get it |
|---|---|---|---|
| <Runtime> | <version, and the file that pins it> | <runs the app> | <official website> |
| Git | any recent | gets a copy of the code | <official website> |

✅ It worked if <the version check shows the right version>.

## 2. Get the code
```
<the project's clone step>
```
✅ It worked if <you see the project folder and its main files>.

## 3. Add the app's libraries
```
<the project's dependency step>
```
✅ It worked if <it finishes with no error lines>.

## 4. Fill in the secret values
Create the local environment file the project expects, and fill in each value. **Never share this file or commit it to git.**

| Variable name | What it is | Where to get it | Required? |
|---|---|---|---|
| `<NAME>` | <plain words> | <dashboard → page> | <Yes / only for X> |

## 5. Set up the database
<steps, or "This app has no database.">

## 6. Run it
```
<the project's run step>
```
✅ It worked if <the local address shows what>.

## 7. Run the tests
```
<the project's test step>
```
✅ It worked if <N passed, 0 failed>.

## 8. Deploy
<How deploys happen (for example, a push to `main` deploys on the host), and how to deploy by hand.>

## Can't be recovered from the code
| What | Where it lives | Backed up? |
|---|---|---|
| <Customer data> | <database host> | <Not confirmed> |
| <Domain> | <registrar> | n/a — keep the login |
