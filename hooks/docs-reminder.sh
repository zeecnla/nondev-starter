#!/bin/sh
# nondev-starter: gentle reminder to keep docs/nondev/ current.
#   docs-reminder.sh stop     (Stop hook)  nudges Claude at most once per session when code
#                             changed but docs/nondev/ didn't. Never loops; never blocks twice.
#   docs-reminder.sh session  (SessionStart hook)  adds one line of context if docs look stale.
# Silent (exit 0, no output) whenever docs/nondev/ doesn't exist or anything is unexpected.

mode="${1:-stop}"
input=$(cat 2>/dev/null)

root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
docs="$root/docs/nondev"
[ -d "$docs" ] || exit 0
command -v git >/dev/null 2>&1 || exit 0
git -C "$root" rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

# Code commits since docs/nondev was last committed (0 if docs were never committed).
last_docs=$(git -C "$root" log -1 --format=%H -- docs/nondev 2>/dev/null)
stale=0
if [ -n "$last_docs" ]; then
  stale=$(git -C "$root" rev-list --count "$last_docs..HEAD" -- . ':(exclude)docs' 2>/dev/null || echo 0)
fi

if [ "$mode" = "session" ]; then
  if [ "${stale:-0}" -gt 0 ] 2>/dev/null; then
    echo "nondev-starter: docs/nondev/ may be out of date: $stale commit(s) changed code since the owner docs were last updated. If relevant to this session's work, offer to run the nondev-sync skill."
  fi
  exit 0
fi

# ---- Stop hook ----
# Never re-trigger while Claude is already continuing because of a Stop hook.
printf '%s' "$input" | grep -Eq '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0

# Uncommitted code changes (outside docs/) and whether docs/nondev has uncommitted edits.
code_dirty=$(git -C "$root" status --porcelain -- . ':(exclude)docs' 2>/dev/null | head -n 1)
docs_dirty=$(git -C "$root" status --porcelain -- docs/nondev 2>/dev/null | head -n 1)

needs=0
[ -n "$code_dirty" ] && [ -z "$docs_dirty" ] && needs=1
[ "${stale:-0}" -gt 0 ] 2>/dev/null && [ -z "$docs_dirty" ] && needs=1
[ "$needs" -eq 1 ] || exit 0

# At most one reminder per session.
session=$(printf '%s' "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
gitdir=$(git -C "$root" rev-parse --absolute-git-dir 2>/dev/null)
marker="$gitdir/nondev-reminded"
if [ -n "$session" ] && [ -n "$gitdir" ]; then
  [ -f "$marker" ] && [ "$(cat "$marker" 2>/dev/null)" = "$session" ] && exit 0
  printf '%s' "$session" > "$marker" 2>/dev/null
fi

cat <<'EOF'
{"decision":"block","reason":"nondev-starter reminder (shown once per session): code changed but docs/nondev/ did not. Briefly check whether this session's work fixed a breaking bug (incident-log), added/changed/removed a feature or service (decision-log, app-map), changed setup or deploy steps (run-from-zero), or touched endpoints, auth, keys, payments or dependencies (security-audit). If so, use the nondev-sync skill to update only those docs. If none apply, just refresh the Last updated line in docs/nondev/README.md, say 'Docs are still accurate' in one line, and finish."}
EOF
exit 0
