#!/usr/bin/env bash
# Solution to the Stage 3 exercise (README 3.12): main moved on while you were
# working. Rebase your feature, resolve the one real conflict, squash the
# review fixups, and finish with a linear branch that fast-forwards into main.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo exercise
git config merge.conflictStyle zdiff3

commit_file settings.ini "timeout=30" "chore: settings"
git switch -q -c feature
commit_file settings.ini "timeout=30
retries=3" "feat: add retries"
commit_file client.txt "client" "feat: add client"
printf 'client v2\n' > client.txt
git add client.txt
tick
git commit -q --fixup=HEAD
git switch -q main
commit_file settings.ini "timeout=60" "perf: raise timeout"

# Rebase with autosquash in one pass; it stops at the conflicting commit.
git switch -q feature
GIT_SEQUENCE_EDITOR=: git rebase -i --autosquash main >/dev/null 2>&1 || true
assert_eq "settings.ini" "$(git diff --name-only --diff-filter=U)" "the rebase paused on settings.ini"

# Keep both intentions: main's timeout and the feature's retries.
printf 'timeout=60\nretries=3\n' > settings.ini
git add settings.ini
GIT_EDITOR=true git rebase --continue >/dev/null 2>&1

assert_eq "2" "$(git rev-list --count main..feature)" "two clean commits remain (fixup folded in)"
assert_eq "timeout=60|retries=3" "$(git show feature:settings.ini | tr '\n' '|' | sed 's/|$//')" "the resolution kept both changes"
assert_eq "client v2" "$(git show feature:client.txt)" "the fixup content is in the client commit"
assert_status 0 "main is an ancestor of feature" git merge-base --is-ancestor main feature

git switch -q main
git merge -q --ff-only feature
assert_eq "$(git rev-parse feature)" "$(git rev-parse main)" "main fast-forwarded: linear history"

finish
