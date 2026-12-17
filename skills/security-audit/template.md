# Security audit: <App name>

Last updated: YYYY-MM-DD · commit <sha>

## Overall grade: <A–F>
<One sentence: why this grade, and the single most important thing to do.>

## Findings
| # | Severity | Finding | Where | How we know |
|---|---|---|---|---|
| 1 | 🔴 Critical | <short title> | `path/to/file` | Checked in code |

### 1. 🔴 <Short title>
- **The risk:** <plain words>
- **What could happen:** <"Anyone could…">
- **Where:** `path/to/file` (line N)
- **Fix:** <high-level fix>
- **How we know:** Checked in code / Needs a human to verify: <what to check, and where>

## Every way into the app
| Path | What it does | Who can use it | Checks login? | Checks it's *their* data? | File |
|---|---|---|---|---|---|
| `GET /api/...` | <...> | Public / Logged in / Admin | Yes/No/n/a | Yes/No/n/a | `path` |

## Who can see or change what
| Data | Public | Logged-in user | Admin |
|---|---|---|---|
| <Orders> | – | Read own | Read/edit all |

## Secrets and keys
| Setting (name only) | Used where | Exposed to browser? | Status |
|---|---|---|---|
| `<NAME>` | server only | No | OK |

## Packages
<Audit summary: N critical, N high… or "Not run: reason".>

## What's done well
- <Keep doing this.>

## Questions to ask a developer
1. <Specific question this audit couldn't answer.>

---
Audited at commit `<sha>` on YYYY-MM-DD. This is an AI-assisted review, not a professional penetration test.
