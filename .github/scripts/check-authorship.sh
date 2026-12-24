#!/usr/bin/env bash
# Checks that every new commit is signed off by its author and that no commit,
# branch or pull request credits an AI tool.
#
# Reads BASE and HEAD (commit range) and the optional PR_BRANCH, PR_TITLE and
# PR_BODY from the environment. Exits with 1 when any check fails.
set -euo pipefail

tools='claude (code|opus|sonnet|haiku|fable)|\[?claude code|chatgpt|openai|codex|copilot|gemini|cursor|devin|aider'
emails='@(anthropic|openai|cursor)\.com|copilot|devin-ai'
identity="$tools|$emails"
credit="^[[:space:]]*(co-authored-by|signed-off-by|assisted-by|generated-by):.*($identity)|(generated|created|written|made) (with|by|using) .{0,3}($tools|claude|ai\b)"
failed=0

fail() {
  echo "::error::$1"
  failed=1
}

# A new branch or a rewritten history has no usable base, so main is used.
if ! git merge-base --is-ancestor "$BASE" "$HEAD" 2>/dev/null && ! git merge-base "$BASE" "$HEAD" >/dev/null 2>&1; then
  BASE=origin/main
fi

commits=$(git rev-list --no-merges "$BASE..$HEAD")
for commit in $commits; do
  short=${commit:0:8}
  author=$(git log -1 --format='%an <%ae>' "$commit")
  people=$(git log -1 --format='%an <%ae>%n%cn <%ce>' "$commit")
  message=$(git log -1 --format=%B "$commit")
  signoffs=$(git log -1 --format='%(trailers:key=Signed-off-by,valueonly)' "$commit")

  grep -qxiF -- "$author" <<<"$signoffs" || fail "$short has no Signed-off-by line matching its author. Use git commit -s."
  ! grep -qiE -- "$identity" <<<"$people" || fail "$short names an AI tool as author or committer."
  ! grep -qiE -- "$credit" <<<"$message" || fail "$short credits an AI tool in its message."
done

! grep -qiE '^(claude|codex|copilot|cursor|devin)/' <<<"${PR_BRANCH:-}" || fail "The branch name credits an AI tool."
! grep -qiE -- "$credit" <<<"${PR_TITLE:-}"$'\n'"${PR_BODY:-}" || fail "The pull request text credits an AI tool."

[ "$failed" -eq 0 ] && echo "Checked $(wc -w <<<"$commits") commits."
exit "$failed"
