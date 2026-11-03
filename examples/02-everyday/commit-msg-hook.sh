#!/usr/bin/env bash
# README 2.5: enforce Conventional Commits with a shared commit-msg hook.
# Tests bin/conventional-commit.sh directly, then wires it in with core.hooksPath.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
validator="$here/bin/conventional-commit.sh"
sandbox

check() {  # check <message>: run the validator on a message, print its exit code
  printf '%s\n' "$1" > msg.txt
  local rc=0
  bash "$validator" msg.txt >/dev/null 2>&1 || rc=$?
  echo "$rc"
}

assert_eq "0" "$(check 'feat: add login endpoint')" "type and description"
assert_eq "0" "$(check 'fix(api): handle empty body')" "type with scope"
assert_eq "0" "$(check 'fixup! feat: add login endpoint')" "autosquash markers pass through"
assert_eq "1" "$(check 'added stuff')" "no type is rejected"
assert_eq "1" "$(check 'feature: add login')" "unknown type is rejected"
assert_eq "1" "$(check 'docs: update readme.')" "trailing period is rejected"
assert_eq "1" "$(check 'feat: Add login')" "capitalised description is rejected"
assert_eq "1" "$(check "feat: $(printf 'x%.0s' {1..80})")" "headers over 72 characters are rejected"
assert_eq "1" "$(check '')" "empty message is rejected"

printf 'refactor(router)!: drop v1 routes\n' > msg.txt
assert_eq "breaking" "$(bash "$validator" msg.txt)" "! marks a breaking change"
printf 'feat: new config format\n\nBREAKING CHANGE: old keys are ignored\n' > msg.txt
assert_eq "breaking" "$(bash "$validator" msg.txt)" "a BREAKING CHANGE footer also marks it"

# Wire it into a repository. core.hooksPath points at a versioned directory,
# so every clone gets the same hook after one config command.
new_repo hooked
mkdir .githooks
printf '#!/bin/sh\nexec bash "%s" "$1"\n' "$validator" > .githooks/commit-msg
chmod +x .githooks/commit-msg
git config core.hooksPath .githooks
printf 'x\n' > file.txt
git add file.txt

tick
assert_status 1 "the hook blocks a bad message" git commit -q -m "wip"
assert_eq "0" "$(git rev-list --count --all)" "nothing was committed"
assert_status 0 "the hook accepts a good message" git commit -q -m "chore: add file"
assert_eq "chore: add file" "$(git log -1 --format=%s)" "the commit landed"
assert_status 0 "--no-verify skips the hook (why CI must check too)" git commit -q --allow-empty --no-verify -m "wip"

finish
