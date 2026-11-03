#!/usr/bin/env bash
# README 3.4 and 3.5: conflict markers, index stages, --ours/--theirs, and rerere.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo conflicts
git config merge.conflictStyle zdiff3

commit_file server.conf "port=3000" "chore: default port"
git switch -q -c feature
commit_file server.conf "port=8080" "feat: use 8080"
git switch -q main
commit_file server.conf "port=4000" "fix: use 4000"

assert_status 1 "the merge stops with a conflict" git merge feature
assert_eq "server.conf" "$(git diff --name-only --diff-filter=U)" "--diff-filter=U lists unmerged paths"

# zdiff3 shows ours, the common base, and theirs.
file="$(cat server.conf)"
assert_match '<<<<<<< HEAD' "$file" "ours section"
assert_match '\|\|\|\|\|\|\| [0-9a-f]+' "$file" "base section (zdiff3 / diff3 only)"
assert_match 'port=3000' "$file" "the base value is shown"
assert_match '>>>>>>> feature' "$file" "theirs section"

# During a conflict the index holds three stages for the path.
assert_eq "1 2 3" "$(git ls-files -u server.conf | awk '{print $3}' | tr '\n' ' ' | sed 's/ $//')" "stage 1 = base, 2 = ours, 3 = theirs"
assert_eq "port=8080" "$(git show :3:server.conf)" ":3:path reads the incoming version"

# Resolve by taking theirs, then conclude.
git checkout -q --theirs server.conf
git add server.conf
tick
git commit -q --no-edit
assert_eq "port=8080" "$(cat server.conf)" "resolved to the feature value"
assert_eq "2" "$(git rev-list --parents -n1 HEAD | wc -w | tr -d ' ' | awk '{print $1 - 1}')" "the resolution is a merge commit"

# rerere: record a resolution once, replay it automatically next time.
cd "$WORK"
new_repo rerere
git config rerere.enabled true
commit_file greet.txt "hello" "chore: greet"
git switch -q -c topic
commit_file greet.txt "hello, world" "feat: wider greeting"
git switch -q main
commit_file greet.txt "hi" "feat: shorter greeting"

git merge topic >/dev/null 2>&1 || true
printf 'hi, world\n' > greet.txt
git add greet.txt
tick
git commit -q --no-edit 2>/dev/null  # rerere records the pre-image and post-image here
assert_match '^[0-9a-f]+' "$(ls .git/rr-cache)" "rr-cache holds the recorded resolution"

# Throw the merge away and do it again: the same conflict appears...
git reset -q --hard HEAD~1
out="$(git merge topic 2>&1 || true)"
assert_match "Resolved 'greet.txt' using previous resolution" "$out" "...and rerere resolves it"
assert_eq "hi, world" "$(cat greet.txt)" "the file has the recorded resolution"
assert_eq "greet.txt" "$(git diff --name-only --diff-filter=U)" "the path stays unmerged until you add it (or set rerere.autoUpdate)"

git merge --abort
assert_eq "hi" "$(cat greet.txt)" "merge --abort restores the pre-merge state"

finish
